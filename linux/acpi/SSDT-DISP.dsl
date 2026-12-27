DefinitionBlock ("", "SSDT", 2, "XEGFX", "SSDTDISP", 0x00001000)
{
    Scope (\_SB)
    {
        /*
         * ACPI display node for UEFIGraphicsFB / IONDRVFramebuffer.
         * macOS's generic display chain binds IONDRVFramebuffer to an
         * IOPlatformDevice named "display"; AppleACPIPlatformExpert sets
         * name = _HID. Neither our OEM DSDT nor the 440 reference has a
         * _HID "display" device, so UEFIGraphicsFB has nothing to bind to
         * and the firmware framebuffer never becomes a display.
         * This creates exactly that node; UEFIGraphicsFB then publishes
         * PE_state.video as the device memory and IONDRVFramebuffer lights
         * the panel without any GPU driver.
         * _HID is returned from a method: the literal "display" is not a
         * valid EISA-style PNP id and iasl rejects it in Name ().
         */
        Device (DISP)
        {
            Method (_HID, 0, NotSerialized)
            {
                Return ("display")
            }

            Name (_STR, Unicode ("EFI Display"))
            Method (_STA, 0, NotSerialized)
            {
                Return (0x0B)
            }
        }
    }
}
