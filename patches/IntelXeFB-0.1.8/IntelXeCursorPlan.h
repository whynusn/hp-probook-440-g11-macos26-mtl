// SPDX-License-Identifier: MIT
// Cursor DDB, watermark and descriptor plan for the integrated GPU (LNL/MTL) hardware cursor.
// Pure C++17 header (no IOKit/kernel headers) so the plan can be host-tested.
#pragma once
#include <stdint.h>

namespace intelxecursor {

static constexpr uint32_t kCurDim = 256;
static constexpr uint32_t kCurBytes = kCurDim * kCurDim * 4;
static constexpr uint32_t kCurPages = kCurBytes / 0x1000;   // 64 pages of 4 KB

static constexpr uint32_t kCurDdbBlocks = 32;   // skl_cursor_allocation: max(32 with one pipe, the computed minimum)
static constexpr uint32_t kCurWmEn = 1u << 31;
static constexpr uint32_t kCurWm0Blocks = 16;   // level 0: 16 of the cursor's 32 blocks hold 8 lines of a 1 KB-per-line cursor
static constexpr uint32_t kCurWmSagvBlocks = 24; // SAGV watermark (Display 20.00 HAS_HW_SAGV_WM)

static inline uint32_t curWm0Val() { return kCurWmEn | (4u << 14) | kCurWm0Blocks; }
static inline uint32_t curWmSagvVal() { return kCurWmEn | (8u << 14) | kCurWmSagvBlocks; }

// The cursor descriptor's largest dimension for a coordinate space of `space` pixels on a `panel`-pixel plane.
static inline uint32_t clampCursorDescDim(uint32_t space, uint32_t panel) {
	if (!panel) return kCurDim;
	uint64_t d = (uint64_t)kCurDim * space / panel;
	if (d < 1) d = 1;
	if (d > kCurDim) d = kCurDim;
	return (uint32_t)d;
}

struct DdbPlan {
	bool ok = false;
	bool shrinkPlane = false;
	uint32_t newPlaneBufCfg = 0;
	uint32_t curStart = 0;
};

// PLANE_BUF_CFG1 / CUR_BUF_CFG: bits 11:0 start block, bits 27:16 end block (inclusive).
// The cursor's 32 blocks go right after plane 1's allocation when they fit in the DDB bank (1024 blocks on BMG, 2048 on
// the integrated parts); otherwise, on the integrated parts, they are carved from the top of plane 1's allocation inside
// the same 2048-block bank, as long as plane 1's watermarks still fit in what is left.
static inline DdbPlan planDdb(bool isIgfx, uint32_t planeBuf, uint32_t curBuf, uint32_t wm0, uint32_t wmSagv) {
	DdbPlan p;
	if (curBuf) return p;   // the cursor's DDB is already programmed (firmware or an earlier load)
	const uint32_t start = planeBuf & 0xFFFu, end = (planeBuf >> 16) & 0xFFFu;
	if (end < start) return p;
	if (!isIgfx) {
		if (end >= 0x3E0u) return p;   // end + 1 + 32 > 1024
		p.ok = true;
		p.newPlaneBufCfg = planeBuf;
		p.curStart = end + 1u;
		return p;
	}
	const uint32_t bankEnd = (end & 0x800u) + 0x800u;
	if (end + 1u + kCurDdbBlocks <= bankEnd) {
		p.ok = true;
		p.newPlaneBufCfg = planeBuf;
		p.curStart = end + 1u;
		return p;
	}
	const uint32_t avail = end - start + 1u;
	const uint32_t wm0Blocks = (wm0 & kCurWmEn) ? (wm0 & 0xFFFu) : 0u;
	const uint32_t sagvBlocks = (wmSagv & kCurWmEn) ? (wmSagv & 0xFFFu) : 0u;
	const uint32_t wmBlocks = wm0Blocks > sagvBlocks ? wm0Blocks : sagvBlocks;
	const uint32_t need = (wmBlocks > 0xC0u ? wmBlocks : 0xC0u) + 0x60u;
	if (avail < need) return p;
	p.ok = true;
	p.shrinkPlane = true;
	p.newPlaneBufCfg = ((end - kCurDdbBlocks) << 16) | start;
	p.curStart = end + 1u - kCurDdbBlocks;
	return p;
}

} // namespace intelxecursor
