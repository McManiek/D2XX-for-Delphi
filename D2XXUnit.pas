unit D2XXUnit;

interface

uses
  Winapi.Windows, System.SysUtils, System.UITypes, Vcl.Dialogs;

type

  FT_Result = DWord; // aka. FT_STATUS

  FT_Device = DWord;

  TFT_Handle = NativeUInt; // FT_HANDLE = PVOID (8 bytes on Win64)

// Device Info Node structure for info list functions (aka. FT_DEVICE_LIST_INFO_NODE)
  FT_Device_Info_Node = record
    Flags         : DWord;
    DeviceType    : DWord;
    ID            : DWord;
    LocID         : DWord;
    SerialNumber  : array [0..15] of AnsiChar;
    Description   : array [0..63] of AnsiChar;
    DeviceHandle  : TFT_Handle;
  end;

// Structure to hold program data for FT_EE_Program, FT_EE_ProgramEx, FT_EE_Read
// and FT_EE_ReadEx functions
  FT_Program_Data = record
    Signature1        : DWord; // Header - must be $00000000
    Signature2        : DWord; // Header - must be $ffffffff
    Version           : DWord; // 0 = A/B, 1 = 2C, 2 = R, 3 = 2H, 4 = 4H, 5 = H
    VendorID          : Word;  // $0403
    ProductID         : Word;  // $6001
    Manufacturer      : PAnsiChar; // "FTDI"
    ManufacturerID    : PAnsiChar; // "FT"
    Description       : PAnsiChar; // "USB HS Serial Converter"
    SerialNumber      : PAnsiChar; // "FT000001" if fixed, or NULL
    MaxPower          : Word;  // 0 < MaxPower <= 500
    PnP               : Word;  // 0 = disabled, 1 = enabled
    SelfPowered       : Word;  // 0 = bus powered, 1 = self powered
    RemoteWakeup      : Word;  // 0 = not capable, 1 = capable
// Rev 4 (FT232B) extensions
    Rev4              : Byte;  // non-zero if Rev4 chip, zero otherwise
    IsoIn             : Byte;  // non-zero if in endpoint is isochronous
    IsoOut            : Byte;  // non-zero if out endpoint is isochronous
    PullDownEnable    : Byte;  // non-zero if pull down enabled
    SerNumEnable      : Byte;  // non-zero if serial number to be used
    USBVersionEnable  : Byte;  // non-zero if chip uses USBVersion
    USBVersion        : Word;  // BCD ($0200 => USB2)
// Rev 5 (FT2232C) extensions
    Rev5              : Byte;  // non-zero if Rev5 chip, zero otherwise
    IsoInA            : Byte;  // non-zero if in endpoint is isochronous
    IsoInB            : Byte;  // non-zero if in endpoint is isochronous
    IsoOutA           : Byte;  // non-zero if out endpoint is isochronous
    IsoOutB           : Byte;  // non-zero if out endpoint is isochronous
    PullDownEnable5   : Byte;  // non-zero if pull down enabled
    SerNumEnable5     : Byte;  // non-zero if serial number to be used
    USBVersionEnable5 : Byte;  // non-zero if chip uses USBVersion
    USBVersion5       : Word;  // BCD ($0200 => USB2)
    AIsHighCurrent    : Byte;  // non-zero if interface is high current
    BIsHighCurrent    : Byte;  // non-zero if interface is high current
    IFAIsFifo         : Byte;  // non-zero if interface is 245 FIFO
    IFAIsFifoTar      : Byte;  // non-zero if interface is 245 FIFO CPU target
    IFAIsFastSer      : Byte;  // non-zero if interface is Fast serial
    AIsVCP            : Byte;  // non-zero if interface is to use VCP drivers
    IFBIsFifo         : Byte;  // non-zero if interface is 245 FIFO
    IFBIsFifoTar      : Byte;  // non-zero if interface is 245 FIFO CPU target
    IFBIsFastSer      : Byte;  // non-zero if interface is Fast serial
    BIsVCP            : Byte;  // non-zero if interface is to use VCP drivers
// Rev 6 (FT232R) extensions
    UseExtOsc         : Byte;  // Use External Oscillator
    HighDriveIOs      : Byte;  // High Drive I/O's
    EndpointSize      : Byte;  // Endpoint size
    PullDownEnableR   : Byte;  // non-zero if pull down enabled
    SerNumEnableR     : Byte;  // non-zero if serial number to be used
    InvertTXD         : Byte;  // non-zero if invert TXD
    InvertRXD         : Byte;  // non-zero if invert RXD
    InvertRTS         : Byte;  // non-zero if invert RTS
    InvertCTS         : Byte;  // non-zero if invert CTS
    InvertDTR         : Byte;  // non-zero if invert DTR
    InvertDSR         : Byte;  // non-zero if invert DSR
    InvertDCD         : Byte;  // non-zero if invert DCD
    InvertRI          : Byte;  // non-zero if invert RI
    Cbus0             : Byte;  // Cbus Mux control
    Cbus1             : Byte;  // Cbus Mux control
    Cbus2             : Byte;  // Cbus Mux control
    Cbus3             : Byte;  // Cbus Mux control
    Cbus4             : Byte;  // Cbus Mux control
    RIsD2XX           : Byte;  // non-zero if using D2XX driver
// Rev 7 (FT2232H) extensions
    PullDownEnable7   : Byte; // non-zero if pull down enabled
    SerNumEnable7     : Byte; // non-zero if serial number to be used
    ALSlowSlew        : Byte; // non-zero if AL pins have slow slew
    ALSchmittInput    : Byte; // non-zero if AL pins are Schmitt input
    ALDriveCurrent    : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    AHSlowSlew        : Byte; // non-zero if AH pins have slow slew
    AHSchmittInput    : Byte; // non-zero if AH pins are Schmitt input
    AHDriveCurrent    : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    BLSlowSlew        : Byte; // non-zero if BL pins have slow slew
    BLSchmittInput    : Byte; // non-zero if BL pins are Schmitt input
    BLDriveCurrent    : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    BHSlowSlew        : Byte; // non-zero if BH pins have slow slew
    BHSchmittInput    : Byte; // non-zero if BH pins are Schmitt input
    BHDriveCurrent    : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    IFAIsFifo7        : Byte; // non-zero if interface is 245 FIFO
    IFAIsFifoTar7     : Byte; // non-zero if interface is 245 FIFO CPU target
    IFAIsFastSer7     : Byte; // non-zero if interface is Fast serial
    AIsVCP7           : Byte; // non-zero if interface is to use VCP drivers
    IFBIsFifo7        : Byte; // non-zero if interface is 245 FIFO
    IFBIsFifoTar7     : Byte; // non-zero if interface is 245 FIFO CPU target
    IFBIsFastSer7     : Byte; // non-zero if interface is Fast serial
    BIsVCP7           : Byte; // non-zero if interface is to use VCP drivers
    PowerSaveEnable   : Byte; // non-zero if using BCBUS7 to save power for self-powered designs
// Rev 8 (FT4232H) extensions
    PullDownEnable8   : Byte; // non-zero if pull down enabled
    SerNumEnable8     : Byte; // non-zero if serial number to be used
    ASlowSlew         : Byte; // non-zero if A pins have slow slew
    ASchmittInput     : Byte; // non-zero if A pins are Schmitt input
    ADriveCurrent     : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    BSlowSlew         : Byte; // non-zero if B pins have slow slew
    BSchmittInput     : Byte; // non-zero if B pins are Schmitt input
    BDriveCurrent     : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    CSlowSlew         : Byte; // non-zero if C pins have slow slew
    CSchmittInput     : Byte; // non-zero if C pins are Schmitt input
    CDriveCurrent     : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    DSlowSlew         : Byte; // non-zero if D pins have slow slew
    DSchmittInput     : Byte; // non-zero if D pins are Schmitt input
    DDriveCurrent     : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    ARIIsTXDEN        : Byte; // non-zero if port A uses RI as RS485 TXDEN
    BRIIsTXDEN        : Byte; // non-zero if port B uses RI as RS485 TXDEN
    CRIIsTXDEN        : Byte; // non-zero if port C uses RI as RS485 TXDEN
    DRIIsTXDEN        : Byte; // non-zero if port D uses RI as RS485 TXDEN
    AIsVCP8           : Byte; // non-zero if interface is to use VCP drivers
    BIsVCP8           : Byte; // non-zero if interface is to use VCP drivers
    CIsVCP8           : Byte; // non-zero if interface is to use VCP drivers
    DIsVCP8           : Byte; // non-zero if interface is to use VCP drivers
// Rev 9 (FT232H) extensions
    PullDownEnableH   : Byte; // non-zero if pull down enabled
    SerNumEnableH     : Byte; // non-zero if serial number to be used
    ACSlowSlewH       : Byte; // non-zero if AC pins have slow slew
    ACSchmittInputH   : Byte; // non-zero if AC pins are Schmitt input
    ACDriveCurrentH   : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    ADSlowSlewH       : Byte; // non-zero if AD pins have slow slew
    ADSchmittInputH   : Byte; // non-zero if AD pins are Schmitt input
    ADDriveCurrentH   : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    Cbus0H            : Byte; // Cbus Mux control
    Cbus1H            : Byte; // Cbus Mux control
    Cbus2H            : Byte; // Cbus Mux control
    Cbus3H            : Byte; // Cbus Mux control
    Cbus4H            : Byte; // Cbus Mux control
    Cbus5H            : Byte; // Cbus Mux control
    Cbus6H            : Byte; // Cbus Mux control
    Cbus7H            : Byte; // Cbus Mux control
    Cbus8H            : Byte; // Cbus Mux control
    Cbus9H            : Byte; // Cbus Mux control
    IsFifoH           : Byte; // non-zero if interface is 245 FIFO
    IsFifoTarH        : Byte; // non-zero if interface is 245 FIFO CPU target
    IsFastSerH        : Byte; // non-zero if interface is Fast serial
    IsFT1248H         : Byte; // non-zero if interface is FT1248
    FT1248CpolH       : Byte; // FT1248 clock polarity - clock idle high (1) or clock idle low (0)
    FT1248LsbH        : Byte; // FT1248 data is LSB (1) or MSB (0)
    FT1248FlowControlH: Byte; // FT1248 flow control enable
    IsVCPH            : Byte; // non-zero if interface is to use VCP drivers
    PowerSaveEnableH  : Byte; // non-zero if using ACBUS7 to save power for self-powered designs
  end;

// FT Common EEPROM header structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_Header = record
    DeviceType        : FT_Device; // FTxxxx device type to be programmed
// Device descriptor options
    VendorID          : Word;      // $0403
    ProductID         : Word;      // $6001
    SerNumEnable      : Byte;      // non-zero if serial number to be used
// Config descriptor options
    MaxPower          : Word;      // 0 < MaxPower <= 500
    SelfPowered       : Byte;      // 0 = bus powered, 1 = self powered
    RemoteWakeup      : Byte;      // 0 = not capable, 1 = capable
// Hardware options
    PullDownEnable    : Byte;      // non-zero if pull down in suspend enabled
  end;

// FT232B EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_232B = record
// Common header
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
  end;

// FT2232C EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_2232 = record
// Common header
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
// Drive options
    AIsHighCurrent    : Byte;   // non-zero if interface is high current
    BIsHighCurrent    : Byte;   // non-zero if interface is high current
    // Hardware options
    AIsFifo           : Byte;   // non-zero if interface is 245 FIFO
    AIsFifoTar        : Byte;   // non-zero if interface is 245 FIFO CPU target
    AIsFastSer        : Byte;   // non-zero if interface is Fast serial
    BIsFifo           : Byte;   // non-zero if interface is 245 FIFO
    BIsFifoTar        : Byte;   // non-zero if interface is 245 FIFO CPU target
    BIsFastSer        : Byte;   // non-zero if interface is Fast serial
    // Driver option
    ADriverType       : Byte;   // non-zero if interface is to use VCP drivers
    BDriverType       : Byte;   // non-zero if interface is to use VCP drivers
  end;

// FT232R EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_232R = record
// Common header
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
// Drive options
    IsHighCurrent     : Byte;   // non-zero if interface is high current
// Hardware options
    UseExtOsc         : Byte;   // Use External Oscillator
    InvertTXD         : Byte;   // non-zero if invert TXD
    InvertRXD         : Byte;   // non-zero if invert RXD
    InvertRTS         : Byte;   // non-zero if invert RTS
    InvertCTS         : Byte;   // non-zero if invert CTS
    InvertDTR         : Byte;   // non-zero if invert DTR
    InvertDSR         : Byte;   // non-zero if invert DSR
    InvertDCD         : Byte;   // non-zero if invert DCD
    InvertRI          : Byte;   // non-zero if invert RI
    Cbus0             : Byte;   // Cbus Mux control
    Cbus1             : Byte;   // Cbus Mux control
    Cbus2             : Byte;   // Cbus Mux control
    Cbus3             : Byte;   // Cbus Mux control
    Cbus4             : Byte;   // Cbus Mux control
// Driver option
    DriverType        : Byte;   // non-zero if using D2XX driver
  end;

// FT2232H EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_2232H = record
// Common header
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
// Drive options
    ALSlowSlew        : Byte;   // non-zero if AL pins have slow slew
    ALSchmittInput    : Byte;   // non-zero if AL pins are Schmitt input
    ALDriveCurrent    : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
    AHSlowSlew        : Byte;   // non-zero if AH pins have slow slew
    AHSchmittInput    : Byte;   // non-zero if AH pins are Schmitt input
    AHDriveCurrent    : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
    BLSlowSlew        : Byte;   // non-zero if BL pins have slow slew
    BLSchmittInput    : Byte;   // non-zero if BL pins are Schmitt input
    BLDriveCurrent    : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
    BHSlowSlew        : Byte;   // non-zero if BH pins have slow slew
    BHSchmittInput    : Byte;   // non-zero if BH pins are Schmitt input
    BHDriveCurrent    : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
// Hardware options
    AIsFifo           : Byte;   // non-zero if interface is 245 FIFO
    AIsFifoTar        : Byte;   // non-zero if interface is 245 FIFO CPU target
    AIsFastSer        : Byte;   // non-zero if interface is Fast serial
    BIsFifo           : Byte;   // non-zero if interface is 245 FIFO
    BIsFifoTar        : Byte;   // non-zero if interface is 245 FIFO CPU target
    BIsFastSer        : Byte;   // non-zero if interface is Fast serial
    PowerSaveEnable   : Byte;   // non-zero if using BCBUS7 to save power for self-powered designs
// Driver option
    ADriverType       : Byte;   // non-zero if interface is to use VCP drivers
    BDriverType       : Byte;   // non-zero if interface is to use VCP drivers
  end;

// FT4232H EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_4232H = record
// Common header
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
// Drive options
    ASlowSlew         : Byte;   // non-zero if A pins have slow slew
    ASchmittInput     : Byte;   // non-zero if A pins are Schmitt input
    ADriveCurrent     : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
    BSlowSlew         : Byte;   // non-zero if B pins have slow slew
    BSchmittInput     : Byte;   // non-zero if B pins are Schmitt input
    BDriveCurrent     : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
    CSlowSlew         : Byte;   // non-zero if C pins have slow slew
    CSchmittInput     : Byte;   // non-zero if C pins are Schmitt input
    CDriveCurrent     : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
    DSlowSlew         : Byte;   // non-zero if D pins have slow slew
    DSchmittInput     : Byte;   // non-zero if D pins are Schmitt input
    DDriveCurrent     : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
// Hardware options
    ARIIsTXDEN        : Byte;   // non-zero if port A uses RI as RS485 TXDEN
    BRIIsTXDEN        : Byte;   // non-zero if port B uses RI as RS485 TXDEN
    CRIIsTXDEN        : Byte;   // non-zero if port C uses RI as RS485 TXDEN
    DRIIsTXDEN        : Byte;   // non-zero if port D uses RI as RS485 TXDEN
// Driver option
    ADriverType       : Byte;   // non-zero if interface is to use VCP drivers
    BDriverType       : Byte;   // non-zero if interface is to use VCP drivers
    CDriverType       : Byte;   // non-zero if interface is to use VCP drivers
    DDriverType       : Byte;   // non-zero if interface is to use VCP drivers
  end;

// FT232H EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_232H = record
// Common header
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
// Drive options
    ACSlowSlew        : Byte;   // non-zero if AC bus pins have slow slew
    ACSchmittInput    : Byte;   // non-zero if AC bus pins are Schmitt input
    ACDriveCurrent    : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
    ADSlowSlew        : Byte;   // non-zero if AD bus pins have slow slew
    ADSchmittInput    : Byte;   // non-zero if AD bus pins are Schmitt input
    ADDriveCurrent    : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
// CBUS options
    Cbus0             : Byte;   // Cbus Mux control
    Cbus1             : Byte;   // Cbus Mux control
    Cbus2             : Byte;   // Cbus Mux control
    Cbus3             : Byte;   // Cbus Mux control
    Cbus4             : Byte;   // Cbus Mux control
    Cbus5             : Byte;   // Cbus Mux control
    Cbus6             : Byte;   // Cbus Mux control
    Cbus7             : Byte;   // Cbus Mux control
    Cbus8             : Byte;   // Cbus Mux control
    Cbus9             : Byte;   // Cbus Mux control
// FT1248 options
    FT1248Cpol        : Byte;   // FT1248 clock polarity - clock idle high (1) or clock idle low (0)
    FT1248Lsb         : Byte;   // FT1248 data is LSB (1) or MSB (0)
    FT1248FlowControl : Byte;   // FT1248 flow control enable
// Hardware options
    IsFifo            : Byte;   // non-zero if interface is 245 FIFO
    IsFifoTar         : Byte;   // non-zero if interface is 245 FIFO CPU target
    IsFastSer         : Byte;   // non-zero if interface is Fast serial
    IsFT1248         : Byte;    // non-zero if interface is FT1248
    PowerSaveEnable   : Byte;   //
// Driver option
    DriverType        : Byte;   // non-zero if interface is to use VCP drivers
  end;

// FT X-Series EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_X_Series = record
// Common header
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
// Drive options
    ACSlowSlew        : Byte; // non-zero if AC bus pins have slow slew
    ACSchmittInput    : Byte; // non-zero if AC bus pins are Schmitt input
    ACDriveCurrent    : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    ADSlowSlew        : Byte; // non-zero if AD bus pins have slow slew
    ADSchmittInput    : Byte; // non-zero if AD bus pins are Schmitt input
    ADDriveCurrent    : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
// CBUS options
    Cbus0             : Byte; // Cbus Mux control
    Cbus1             : Byte; // Cbus Mux control
    Cbus2             : Byte; // Cbus Mux control
    Cbus3             : Byte; // Cbus Mux control
    Cbus4             : Byte; // Cbus Mux control
    Cbus5             : Byte; // Cbus Mux control
    Cbus6             : Byte; // Cbus Mux control
// UART signal options
    InvertTXD         : Byte; // non-zero if invert TXD
    InvertRXD         : Byte; // non-zero if invert RXD
    InvertRTS         : Byte; // non-zero if invert RTS
    InvertCTS         : Byte; // non-zero if invert CTS
    InvertDTR         : Byte; // non-zero if invert DTR
    InvertDSR         : Byte; // non-zero if invert DSR
    InvertDCD         : Byte; // non-zero if invert DCD
    InvertRI          : Byte; // non-zero if invert RI
// Battery Charge Detect options
    BCDEnable         : Byte; // Enable Battery Charger Detection
    BCDForceCbusPWREN : Byte; // asserts the power enable signal on CBUS when charging port detected
    BCDDisableSleep   : Byte; // forces the device never to go into sleep mode
// I2C options
    I2CSlaveAddress   : Word; // I2C slave device address
    I2CDeviceId       : DWord; // I2C device ID
    I2CDisableSchmitt : Byte; // Disable I2C Schmitt trigger
// FT1248 options
    FT1248Cpol        :  Byte; // FT1248 clock polarity - clock idle high (1) or clock idle low (0)
    FT1248Lsb         :  Byte; // FT1248 data is LSB (1) or MSB (0)
    FT1248FlowControl :  Byte; // FT1248 flow control enable
// Hardware options
    RS485EchoSuppress :  Byte;
    PowerSaveEnable   :  Byte;
// Driver option
    DriverType        :  Byte; // non-zero if interface is to use VCP drivers
  end;

// FT4222H EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
  FT_EEPROM_4222H = record
// Common header, etc.
    common            : FT_EEPROM_Header;// common elements for all device EEPROMs
    Revision          : AnsiChar; // 'A', 'B', 'C', or 'D'.
    I2C_Slave_Address : Byte;
// Suspend
    SPISuspend        : Byte; // 0 for "Disable SPI, tristate pins", 2 for "Keep SPI pin status", 3 for "Enable SPI pin control"
    SuspendOutPol     : Byte; // 0 for negative, 1 for positive (not implemented on Rev A)
    EnableSuspendOut  : Byte; // non-zero to enable (not implemented on Rev A)
// QSPI
    Clock_SlowSlew    : Byte; // non-zero if clock pin has slow slew
    Clock_Drive       : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    IO0_SlowSlew      : Byte; // non-zero if IO0 pin has slow slew
    IO1_SlowSlew      : Byte; // non-zero if IO1 pin has slow slew
    IO2_SlowSlew      : Byte; // non-zero if IO2 pin has slow slew
    IO3_SlowSlew      : Byte; // non-zero if IO3 pin has slow slew
    IO_Drive          : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    SlaveSelect_PullUp  : Byte; // non-zero to enable pull up
    SlaveSelect_PullDown: Byte; // non-zero to enable pull down
    SlaveSelect_Drive   : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    SlaveSelect_SlowSlew: Byte; // non-zero if slave select pin has slow slew
    MISO_Suspend        : Byte; // 2 for push-low, 3 for push high, 0 and 1 reserved
    SIMO_Suspend        : Byte; // 2 for push-low, 3 for push high, 0 and 1 reserved
    IO2_IO3_Suspend     : Byte; // 2 for push-low, 3 for push high, 0 and 1 reserved
    SlaveSelect_Suspend : Byte; // 0 for no-change (not implemented on Rev A), 2 for push-low, 3 for push high, 1 reserved
// GPIO
    GPIO0_Drive       : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    GPIO1_Drive       : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    GPIO2_Drive       : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    GPIO3_Drive       : Byte; // valid values are 4mA, 8mA, 12mA, 16mA
    GPIO0_SlowSlew    : Byte; // non-zero if IO0 pin has slow slew
    GPIO1_SlowSlew    : Byte; // non-zero if IO0 pin has slow slew
    GPIO2_SlowSlew    : Byte; // non-zero if IO0 pin has slow slew
    GPIO3_SlowSlew    : Byte; // non-zero if IO0 pin has slow slew
    GPIO0_PullDown    : Byte; // non-zero to enable pull down
    GPIO1_PullDown    : Byte; // non-zero to enable pull down
    GPIO2_PullDown    : Byte; // non-zero to enable pull down
    GPIO3_PullDown    : Byte; // non-zero to enable pull down
    GPIO0_PullUp      : Byte; // non-zero to enable pull up
    GPIO1_PullUp      : Byte; // non-zero to enable pull up
    GPIO2_PullUp      : Byte; // non-zero to enable pull up
    GPIO3_PullUp      : Byte; // non-zero to enable pull up
    GPIO0_OpenDrain   : Byte; // non-zero to enable open drain
    GPIO1_OpenDrain   : Byte; // non-zero to enable open drain
    GPIO2_OpenDrain   : Byte; // non-zero to enable open drain
    GPIO3_OpenDrain   : Byte; // non-zero to enable open drain
    GPIO0_Suspend     : Byte; // 0 for no-change, 1 for input (not implemented on Rev A), 2 for push-low, 3 for push high
    GPIO1_Suspend     : Byte; // 0 for no-change, 1 for input (not implemented on Rev A), 2 for push-low, 3 for push high
    GPIO2_Suspend     : Byte; // 0 for no-change, 1 for input (not implemented on Rev A), 2 for push-low, 3 for push high
    GPIO3_Suspend     : Byte; // 0 for no-change, 1 for input (not implemented on Rev A), 2 for push-low, 3 for push high
    FallingEdge       : Byte; // non-zero to change GPIO on falling edge
// BCD
    BCD_Disable       : Byte;   // non-zero to disable BCD
    BCD_OutputActiveLow: Byte;  // non-zero to set BCD output active low
    BCD_Drive         : Byte;   // valid values are 4mA, 8mA, 12mA, 16mA
  end;

// Power Delivery structures for use with FT_EEPROM_Read and FT_EEPROM_Program
// PDO Configuration structure, mA supported values 0 to 10230mA, mV supported values 0 to 51100mV
// This is part of the FT_EEPROM_PD structure.
  FT_EEPROM_PD_PDO_mV_mA = record
    PDO1mA            : Word; // PDO1 mA
    PDO1mV            : Word; // PDO1 mV
    PDO2mA            : Word; // PDO2 mA
    PDO2mV            : Word; // PDO2 mV
    PDO3mA            : Word; // PDO3 mA
    PDO3mV            : Word; // PDO3 mV
    PDO4mA            : Word; // PDO4 mA
    PDO4mV            : Word; // PDO4 mV
    PDO5mA            : Word; // PDO5 mA (FTx233HP only)
    PDO5mV            : Word; // PDO5 mV (FTx233HP only)
    PDO6mA            : Word; // PDO6 mA (FTx233HP only)
    PDO6mV            : Word; // PDO6 mV (FTx233HP only)
    PDO7mA            : Word; // PDO7 mA (FTx233HP only)
    PDO7mV            : Word; // PDO7 mV (FTx233HP only)
  end;

// PD EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
// This is appended to the end of the base device structure. e_g.
//    record
//      base : FT_EEPROM_xxx;
//      pd   : FT_EEPROM_PD;
//    end;
// Device GPIO values are:
//    FTx232HP - 0 to 3, 15 for N/A
//    FTx233HP - 0 to 7, 15 for N/A
  FT_EEPROM_PD = record
// Configuration
    srprs             : Byte; // non-zero to enable Sink Request Power Role Swap
    sraprs            : Byte; // non-zero to enable Sink Accept PR Swap
    srrprs            : Byte; // non-zero to enable Source Request PR SWAP
    saprs             : Byte; // non-zero to enable Source Accept PR SWAP
    vconns            : Byte; // non-zero to enable vConn Swap
    passthru          : Byte; // non-zero to enable Pass Through (FTx233HP only)
    extmcu            : Byte; // non-zero to enable External MCU
    pd2en             : Byte; // non-zero to enable PD2 (FTx233HP only)
    pd1autoclk        : Byte; // non-zero to enable PD1 Auto Clock
    pd2autoclk        : Byte; // non-zero to enable PD2 Auto Clock (FTx233HP only)
    useefuse          : Byte; // non-zero to Use EFUSE
    extvconn          : Byte; // non-zero to enable External vConn
// GPIO Configuration
    count             : Byte; // GPIO Count, supported values are 0 to 7
    gpio1             : Byte; // GPIO Number 1, supports device GPIO values
    gpio2             : Byte; // GPIO Number 2, supports device GPIO values
    gpio3             : Byte; // GPIO Number 3, supports device GPIO values
    gpio4             : Byte; // GPIO Number 4, supports device GPIO values
    gpio5             : Byte; // GPIO Number 5, supports device GPIO values (FTx233HP only)
    gpio6             : Byte; // GPIO Number 6, supports device GPIO values (FTx233HP only)
    gpio7             : Byte; // GPIO Number 7, supports device GPIO values (FTx233HP only)
    pd1lden           : Byte; // PD1 Load Enable, supports device GPIO values
    pd2lden           : Byte; // PD2 Load Enable, supports device GPIO values (FTx233HP only)
    dispin            : Byte; // Discharge Pin, supports device GPIO values
    disenbm           : Byte; // Discharge Enable BM, 0 for "Drive Hi", 1 for "Drive Low", 2 for "Input Mode", 3 for "Don't Care"
    disdisbm          : Byte; // Discharge Disable BM, 0 for "Drive Hi", 1 for "Drive Low", 2 for "Input Mode", 3 for "Don't Care"
    ccselect          : Byte; // CC Select Indicator, supports device GPIO values
// ISET Configuration
    iset1             : Byte; // ISET1, supports device GPIO values
    iset2             : Byte; // ISET2, supports device GPIO values
    iset3             : Byte; // ISET3, supports device GPIO values
    extiset           : Byte; // non-zero to enable EXTEND_ISET
    isetpd2           : Byte; // non-zero to enable ISET_PD2
    iseten            : Byte; // non-zero to set ISET_ENABLED
// BM Configuration, 0 for "Drive Hi", 1 for "Drive Low", 2 for "Input Mode", 3 for "Don't Care"
    PDO1_GPIO    : array [1..7] of Byte; // PDO1 GPIO1 to GPIO7
    PDO2_GPIO    : array [1..7] of Byte; // PDO2 GPIO1 to GPIO7
    PDO3_GPIO    : array [1..7] of Byte; // PDO3 GPIO1 to GPIO7
    PDO4_GPIO    : array [1..7] of Byte; // PDO4 GPIO1 to GPIO7
    PDO5_GPIO    : array [1..7] of Byte; // PDO5 GPIO1 to GPIO7 (FTx233HP only)
    PDO6_GPIO    : array [1..7] of Byte; // PDO6 GPIO1 to GPIO7 (FTx233HP only)
    PDO7_GPIO    : array [1..7] of Byte; // PDO7 GPIO1 to GPIO7 (FTx233HP only)
    VSET0V_GPIO  : array [1..7] of Byte; // PDO7 GPIO1 to GPIO7
    VSAFE5V_GPIO : array [1..7] of Byte; // PDO7 GPIO1 to GPIO7
// PDO Configuration structures
    BM_PDO_Sink       : FT_EEPROM_PD_PDO_mV_mA;
    BM_PDO_Source     : FT_EEPROM_PD_PDO_mV_mA;
    BM_PDO_Sink_2     : FT_EEPROM_PD_PDO_mV_mA; // (FTx233HP only)
// PD Timers
    srt               : Byte; // Sender Response Timer
    hrt               : Byte; // Hard Reset Timer
    sct               : Byte; // Source Capability Timer
    dit               : Byte; // Discover Identity Timer
    srcrt             : Word; // Source Recover Timer
    trt               : Word; // Transition Timer
    sofft             : Word; // Source off timer
    nrt               : Word; // No Response Timer
    swct              : Word; // Sink Wait Capability Timer
    snkrt             : Word; // Sink Request Timer
    dt                : Byte; // Discharge Timer
    cnst              : Byte; // Chunk not supported timer
    it                : Word; // Idle Timer
// PD Control
    i2caddr           : Byte;   // I2C Address (hex)
    prou              : DWord;  // Power Reserved for OWN use
    trim1             : DWord;  // TRIM1
    trim2             : DWord;  // TRIM2
    extdc             : Byte;   // non-zero to enable ETERNAL_DC_POWER
  end;

// FT2233HP EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
// FT2232H with power delivery
  FT_EEPROM_2233HP = record
    ft2232h           : FT_EEPROM_2232H;
    pd                : FT_EEPROM_PD;
  end;

// FT4233HP EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
// FT4232H with power delivery
  FT_EEPROM_4233HP = record
    ft4232h           : FT_EEPROM_4232H;
    pd                : FT_EEPROM_PD;
  end;

// FT2232HP EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
// FT2232H with power delivery
  FT_EEPROM_2232HP = record
    ft2232h           : FT_EEPROM_2232H;
    pd                : FT_EEPROM_PD;
  end;

// FT4232HP EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
// FT4232H with power delivery
  FT_EEPROM_4232HP = record
  ft4232h           : FT_EEPROM_4232H;
  pd                : FT_EEPROM_PD;
  end;

// FT233HP EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
// FT233H with power delivery
  FT_EEPROM_233HP = record
  ft232h            : FT_EEPROM_232H;
  pd                : FT_EEPROM_PD;
  end;

// FT232HP EEPROM structure for use with FT_EEPROM_Read and FT_EEPROM_Program
// FT232H with power delivery
  FT_EEPROM_232HP = record
  ft232h            : FT_EEPROM_232H;
  pd                : FT_EEPROM_PD;
  end;

// Exported Functions
// Classic Functions
function GetFTDeviceCount: FT_Result;
function GetFTDeviceSerialNo(DeviceIndex: DWord): FT_Result;
function GetFTDeviceDescription(DeviceIndex: DWord): FT_Result;
function GetFTDeviceLocation(DeviceIndex: DWord): FT_Result;
function Open_USB_Device: FT_Result;
function Open_USB_Device_By_Serial_Number(Serial_Number: string): FT_Result;
function Open_USB_Device_By_Device_Description(Device_Description: string): FT_Result;
function Open_USB_Device_By_Device_Location(Location: DWord): FT_Result;
function Close_USB_Device: FT_Result;
function Read_USB_Device_Buffer(Read_Count: Integer): Integer;
function Write_USB_Device_Buffer(Write_Count: Integer): Integer;
function Reset_USB_Device: FT_Result;
function Set_USB_Device_BaudRate: FT_Result;
function Set_USB_Device_BaudRate_Divisor(Divisor: DWord): FT_Result;
function Set_USB_Device_DataCharacteristics: FT_Result;
function Set_USB_Device_FlowControl: FT_Result;
function Set_USB_Device_RTS: FT_Result;
function Clr_USB_Device_RTS: FT_Result;
function Set_USB_Device_DTR: FT_Result;
function Clr_USB_Device_DTR: FT_Result;
function Get_USB_Device_ModemStatus: FT_Result;
function Set_USB_Device_Chars: FT_Result;
function Purge_USB_Device_Out: FT_Result;
function Purge_USB_Device_In: FT_Result;
function Set_USB_Device_TimeOuts(ReadTimeOut, WriteTimeOut: DWord): FT_Result;
function Get_USB_Device_QueueStatus: FT_Result;
function Set_USB_Device_Break_On: FT_Result;
function Set_USB_Device_Break_Off: FT_Result;
function Get_USB_Device_Status: FT_Result;
function Set_USB_Device_Event_Notification(EventMask: DWord): FT_Result;
function USB_FT_GetDeviceInfo(var DevType, ID: DWord; var SerialNumber, Description: array of AnsiChar): FT_Result;
function Set_USB_Device_Reset_Pipe_Retry_Count(RetryCount: DWord): FT_Result;
function Stop_USB_Device_InTask: FT_Result;
function Restart_USB_Device_InTask: FT_Result;
function Reset_USB_Port: FT_Result;
function Cycle_USB_Port: FT_Result;
function Rescan_USB_Devices: FT_Result;
function Reload_USB_Devices(VID, PID: Word): FT_Result;
function USB_GetComPortNumber(var ComPortNumber: Integer): FT_Result;
function Create_USB_Device_List: FT_Result;
function Get_USB_Device_List: FT_Result;
function Get_USB_Device_List_Detail(Index: DWord): FT_Result;
function Get_USB_Driver_Version(var DrVersion: DWord): FT_Result;
function Get_USB_Library_Version(var LbVersion: DWord): FT_Result;
function USB_SetDeadmanTimeout(DeadmanTimeout: DWord): FT_Result;
function USB_GetQueueStatusEx(var RxBytes: DWord): FT_Result;
function USB_ComPortIdle: FT_Result;
function USB_ComPortCancelIdle: FT_Result;

// EEPROM Functions
function USB_FT_EE_Read(FTversion: Byte): FT_Result;
function USB_FT_AB_EE_Read: FT_Result;
function USB_FT_C_EE_Read: FT_Result;
function USB_FT_R_EE_Read: FT_Result;
function USB_FT_2H_EE_Read: FT_Result;
function USB_FT_4H_EE_Read: FT_Result;
function USB_FT_H_EE_Read: FT_Result;
function USB_FT_EE_Program: FT_Result;
function USB_FT_EE_UARead: FT_Result;
function USB_FT_EE_UAWrite: FT_Result;
function USB_FT_EE_UASize: FT_Result;
// EEPROM functions for all existing FTDI chipset
function FT_EEPROM_Read_232A(var Data: FT_EEPROM_232B): FT_Result;
function FT_EEPROM_Read_232B(var Data: FT_EEPROM_232B): FT_Result;
function FT_EEPROM_Read_2232C(var Data: FT_EEPROM_2232): FT_Result;
function FT_EEPROM_Read_232R(var Data: FT_EEPROM_232R): FT_Result;
function FT_EEPROM_Read_2232H(var Data: FT_EEPROM_2232H): FT_Result;
function FT_EEPROM_Read_4232H(var Data: FT_EEPROM_4232H): FT_Result;
function FT_EEPROM_Read_232H(var Data: FT_EEPROM_232H): FT_Result;
function FT_EEPROM_Read_X_Series(var Data: FT_EEPROM_X_Series): FT_Result;
function FT_EEPROM_Read_4222H(var Data: FT_EEPROM_4222H; variant: FT_Device): FT_Result;
function FT_EEPROM_Read_2233HP(var Data: FT_EEPROM_2233HP): FT_Result;
function FT_EEPROM_Read_4233HP(var Data: FT_EEPROM_4233HP): FT_Result;
function FT_EEPROM_Read_2232HP(var Data: FT_EEPROM_2232HP): FT_Result;
function FT_EEPROM_Read_4232HP(var Data: FT_EEPROM_4232HP): FT_Result;
function FT_EEPROM_Read_233HP(var Data: FT_EEPROM_233HP): FT_Result;
function FT_EEPROM_Read_232HP(var Data: FT_EEPROM_232HP): FT_Result;
function FT_EEPROM_Program_232A(var Data: FT_EEPROM_232B): FT_Result;
function FT_EEPROM_Program_232B(var Data: FT_EEPROM_232B): FT_Result;
function FT_EEPROM_Program_2232C(var Data: FT_EEPROM_2232): FT_Result;
function FT_EEPROM_Program_232R(var Data: FT_EEPROM_232R): FT_Result;
function FT_EEPROM_Program_2232H(var Data: FT_EEPROM_2232H): FT_Result;
function FT_EEPROM_Program_4232H(var Data: FT_EEPROM_4232H): FT_Result;
function FT_EEPROM_Program_232H(var Data: FT_EEPROM_232H): FT_Result;
function FT_EEPROM_Program_X_Series(var Data: FT_EEPROM_X_Series): FT_Result;
function FT_EEPROM_Program_4222H(var Data: FT_EEPROM_4222H; variant: FT_Device): FT_Result;
function FT_EEPROM_Program_2233HP(var Data: FT_EEPROM_2233HP): FT_Result;
function FT_EEPROM_Program_4233HP(var Data: FT_EEPROM_4233HP): FT_Result;
function FT_EEPROM_Program_2232HP(var Data: FT_EEPROM_2232HP): FT_Result;
function FT_EEPROM_Program_4232HP(var Data: FT_EEPROM_4232HP): FT_Result;
function FT_EEPROM_Program_233HP(var Data: FT_EEPROM_233HP): FT_Result;
function FT_EEPROM_Program_232HP(var Data: FT_EEPROM_232HP): FT_Result;
// EEPROM primitives - you need an NDA for EEPROM checksum
function USB_FT_ReadEE(WordAddr: DWord): FT_Result;
function USB_FT_WriteEE(WordAddr: DWord; WordData: Word): FT_Result;
function USB_FT_EraseEE: FT_Result;

// FT2232H, FT4232H, FT232R, FT245R, FT2232, FT232B and FT245B Extended API Functions
function Get_USB_Device_LatencyTimer: FT_Result;
function Set_USB_Device_LatencyTimer(Latency: Byte): FT_Result;
function Get_USB_Device_BitMode(var BitMode: Byte): FT_Result;
function Set_USB_Device_BitMode(Mask, Enable: Byte): FT_Result;
function Set_USB_Parameters(InSize, OutSize: DWord): FT_Result;


var
// Port Handle Returned by the Open Function
// Used by the Subsequent Function Calls
    FT_Handle : TFT_Handle = 0;
// Used to handle multiple device instances in future
// versions. Must be set to 0 for now.
//    PV_Device : DWord = 0;

// Holding Variables for the current settings
// Can be configured visually using the CFGUnit Unit
// or manually before calling SetUp_USB_Device
    FT_Current_Baud : DWord;
    FT_Current_DataBits : Byte;
    FT_Current_StopBits : Byte;
    FT_Current_Parity : Byte;
    FT_Current_FlowControl : Word;
    FT_RTS_On : Boolean;
    FT_DTR_On : Boolean;
    FT_Event_On : Boolean;
    FT_Error_On : Boolean;
    FT_XON_Value : Byte = $11;
    FT_XOFF_Value : Byte = $13;
    FT_EVENT_Value : Byte = $0;
    FT_ERROR_Value : Byte = $0;
// Used by CFGUnit to flag a bad value
    FT_SetupError : Boolean;
// Used to Return the current Modem Status
    FT_Modem_Status : DWord;
//  Used to return the number of bytes pending
//  in the Rx Buffer Queue
    FT_Q_Bytes : DWord;
    FT_TxQ_Bytes : DWord;
    FT_Event_Status : DWord;
//  Used to Enable / Disable the Error Report Dialog
    FT_Enable_Error_Report : Boolean = True;
//  Deposit for Get latency timer
    FT_LatencyRd : Byte;

    FT_DeviceInfoList : array of FT_Device_Info_Node;

    Manufacturer: array [0..63] of AnsiChar;
    ManufacturerID: array [0..15] of AnsiChar;
    Description:  array [0..63] of AnsiChar;
    SerialNumber:  array [0..15] of AnsiChar;
    LocID : DWord;
    EEDataBuffer : FT_Program_Data;
    UserData :  array [0..63] of Byte;
    FT_UA_Size : Integer;
    WordRead : Word;


const
// FT_Result Values
    FT_OK = 0;
    FT_INVALID_HANDLE = 1;
    FT_DEVICE_NOT_FOUND = 2;
    FT_DEVICE_NOT_OPENED = 3;
    FT_IO_ERROR = 4;
    FT_INSUFFICIENT_RESOURCES = 5;
    FT_INVALID_PARAMETER = 6;
    FT_INVALID_BAUD_RATE = 7;
    FT_DEVICE_NOT_OPENED_FOR_ERASE = 8;
    FT_DEVICE_NOT_OPENED_FOR_WRITE = 9;
    FT_FAILED_TO_WRITE_DEVICE = 10;
    FT_EEPROM_READ_FAILED = 11;
    FT_EEPROM_WRITE_FAILED = 12;
    FT_EEPROM_ERASE_FAILED = 13;
    FT_EEPROM_NOT_PRESENT = 14;
    FT_EEPROM_NOT_PROGRAMMED = 15;
    FT_INVALID_ARGS = 16;
    FT_NOT_SUPPORTED = 17;
    FT_OTHER_ERROR = 18;
    FT_DEVICE_LIST_NOT_READY = 19;
// FT_Open_Ex Flags
    FT_OPEN_BY_SERIAL_NUMBER = 1;
    FT_OPEN_BY_DESCRIPTION = 2;
    FT_OPEN_BY_LOCATION = 4;
// FT_List_Devices Flags
    FT_LIST_NUMBER_ONLY = $80000000;
    FT_LIST_BY_INDEX = $40000000;
    FT_LIST_ALL = $20000000;
// Baud Rate Selection
    FT_BAUD_300 = 300;
    FT_BAUD_600 = 600;
    FT_BAUD_1200 = 1200;
    FT_BAUD_2400 = 2400;
    FT_BAUD_4800 = 4800;
    FT_BAUD_9600 = 9600;
    FT_BAUD_14400 = 14400;
    FT_BAUD_19200 = 19200;
    FT_BAUD_38400 = 38400;
    FT_BAUD_57600 = 57600;
    FT_BAUD_115200 = 115200;
    FT_BAUD_230400 = 230400;
    FT_BAUD_460800 = 460800;
    FT_BAUD_921600 = 921600;
// Data Bits Selection
    FT_DATA_BITS_7 = 7;
    FT_DATA_BITS_8 = 8;
// Stop Bits Selection
    FT_STOP_BITS_1 = 0;
    FT_STOP_BITS_2 = 2;
// Parity Selection
    FT_PARITY_NONE = 0;
    FT_PARITY_ODD = 1;
    FT_PARITY_EVEN = 2;
    FT_PARITY_MARK = 3;
    FT_PARITY_SPACE = 4;
// Flow Control Selection
    FT_FLOW_NONE = $0000;
    FT_FLOW_RTS_CTS = $0100;
    FT_FLOW_DTR_DSR = $0200;
    FT_FLOW_XON_XOFF = $0400;
// Purge Commands
    FT_PURGE_RX = 1;
    FT_PURGE_TX = 2;
// Notification Events
    FT_EVENT_RXCHAR = 1;
    FT_EVENT_MODEM_STATUS = 2;
    FT_EVENT_LINE_STATUS = 4;
// Timeouts
    FT_DEFAULT_RX_TIMEOUT = 300;
    FT_DEFAULT_TX_TIMEOUT = 300;
// Device versions (generations) for FT_EE_ functions
    FT_VERSION_AB = 0; // FT232A/B
    FT_VERSION_2C = 1; // FT2232C
    FT_VERSION_R = 2;  // FT232R
    FT_VERSION_2H = 3; // FT2232H
    FT_VERSION_4H = 4; // FT4232H
    FT_VERSION_H = 5;  // FT232H
// Device types
    FT_DEVICE_BM = 0;
    FT_DEVICE_AM = 1;
    FT_DEVICE_100AX = 2;
    FT_DEVICE_UNKNOWN = 3;
    FT_DEVICE_2232C = 4;
    FT_DEVICE_232R = 5;
    FT_DEVICE_2232H = 6;
    FT_DEVICE_4232H = 7;
    FT_DEVICE_232H = 8;
    FT_DEVICE_X_SERIES = 9;
    FT_DEVICE_4222H_0 = 10;
    FT_DEVICE_4222H_1_2 = 11;
    FT_DEVICE_4222H_3 = 12;
    FT_DEVICE_4222_PROG = 13;
    FT_DEVICE_900 = 14;
    FT_DEVICE_930 = 15;
    FT_DEVICE_UMFTPD3A = 16;
    FT_DEVICE_2233HP = 17;
    FT_DEVICE_4233HP = 18;
    FT_DEVICE_2232HP = 19;
    FT_DEVICE_4232HP = 20;
    FT_DEVICE_233HP = 21;
    FT_DEVICE_232HP = 22;
    FT_DEVICE_2232HA = 23;
    FT_DEVICE_4232HA = 24;
    FT_DEVICE_232RN = 25;
    FT_DEVICE_2233HPN = 26;
    FT_DEVICE_4233HPN = 27;
    FT_DEVICE_2232HPN = 28;
    FT_DEVICE_4232HPN = 29;
    FT_DEVICE_233HPN = 30;
    FT_DEVICE_232HPN = 31;
    FT_DEVICE_BM_A = 32;
    FT_DEVICE_230XP = 33;
// Device information flags
    FT_FLAGS_OPENED = 1;
    FT_FLAGS_HISPEED = 2;
// Bit Modes
    FT_BITMODE_RESET = $00;
    FT_BITMODE_ASYNC_BITBANG = $01;
    FT_BITMODE_MPSSE = $02;
    FT_BITMODE_SYNC_BITBANG = $04;
    FT_BITMODE_MCU_HOST = $08;
    FT_BITMODE_FAST_SERIAL = $10;
    FT_BITMODE_CBUS_BITBANG = $20;
    FT_BITMODE_SYNC_FIFO = $40;
// FT232R CBUS Options EEPROM values
    FT_232R_CBUS_TXDEN = $00;   //  Tx Data Enable
    FT_232R_CBUS_PWRON = $01;   //  Power On
    FT_232R_CBUS_RXLED = $02;   //  Rx LED
    FT_232R_CBUS_TXLED = $03;   //  Tx LED
    FT_232R_CBUS_TXRXLED = $04; //  Tx and Rx LED
    FT_232R_CBUS_SLEEP = $05;   //  Sleep
    FT_232R_CBUS_CLK48 = $06;   //  48MHz clock
    FT_232R_CBUS_CLK24 = $07;   //  24MHz clock
    FT_232R_CBUS_CLK12 = $08;   //  12MHz clock
    FT_232R_CBUS_CLK6 = $09;    //  6MHz clock
    FT_232R_CBUS_IOMODE = $0A;  //  IO Mode for CBUS bit-bang
    FT_232R_CBUS_BITBANG_WR = $0B;  //  Bit-bang write strobe
    FT_232R_CBUS_BITBANG_RD = $0C;  //  Bit-bang read strobe
    FT_232R_CBUS0_RXF = $0D;  //  CBUS0 RXF#
    FT_232R_CBUS1_TXE = $0D;  //  CBUS1 TXE#
    FT_232R_CBUS2_RD = $0D;   //  CBUS2 RD#
    FT_232R_CBUS3_WR = $0D;   //  CBUS3 WR#
// FT232H CBUS Options EEPROM values
    FT_232H_CBUS_TRISTATE = $00;  //  Tristate
    FT_232H_CBUS_TXLED = $01;   //  Tx LED
    FT_232H_CBUS_RXLED = $02;   //  Rx LED
    FT_232H_CBUS_TXRXLED = $03; //  Tx and Rx LED
    FT_232H_CBUS_PWREN = $04;   //  Power Enable
    FT_232H_CBUS_SLEEP = $05;   //  Sleep
    FT_232H_CBUS_DRIVE_0 = $06; //  Drive pin to logic 0
    FT_232H_CBUS_DRIVE_1 = $07; //  Drive pin to logic 1
    FT_232H_CBUS_IOMODE = $08;  //  IO Mode for CBUS bit-bang
    FT_232H_CBUS_TXDEN = $09;   //  Tx Data Enable
    FT_232H_CBUS_CLK30 = $0A;   //  30MHz clock
    FT_232H_CBUS_CLK15 = $0B;   //  15MHz clock
    FT_232H_CBUS_CLK7_5 = $0C;  //  7.5MHz clock
// FT X Series CBUS Options EEPROM values
    FT_X_SERIES_CBUS_TRISTATE = $00;  //  Tristate
    FT_X_SERIES_CBUS_TXLED = $01;   //  Tx LED
    FT_X_SERIES_CBUS_RXLED = $02;   //  Rx LED
    FT_X_SERIES_CBUS_TXRXLED = $03; //  Tx and Rx LED
    FT_X_SERIES_CBUS_PWREN = $04;   //  Power Enable
    FT_X_SERIES_CBUS_SLEEP = $05;   //  Sleep
    FT_X_SERIES_CBUS_DRIVE_0 = $06; //  Drive pin to logic 0
    FT_X_SERIES_CBUS_DRIVE_1 = $07; //  Drive pin to logic 1
    FT_X_SERIES_CBUS_IOMODE = $08;    //  IO Mode for CBUS bit-bang
    FT_X_SERIES_CBUS_TXDEN = $09;   //  Tx Data Enable
    FT_X_SERIES_CBUS_CLK24 = $0A;   //  24MHz clock
    FT_X_SERIES_CBUS_CLK12 = $0B;   //  12MHz clock
    FT_X_SERIES_CBUS_CLK6 = $0C;    //  6MHz clock
    FT_X_SERIES_CBUS_BCD_CHARGER = $0D; //  Battery charger detected
    FT_X_SERIES_CBUS_BCD_CHARGER_N = $0E;// Battery charger detected inverted
    FT_X_SERIES_CBUS_I2C_TXE = $0F; //  I2C Tx empty
    FT_X_SERIES_CBUS_I2C_RXF = $10; //  I2C Rx full
    FT_X_SERIES_CBUS_VBUS_SENSE = $11;  //  Detect VBUS
    FT_X_SERIES_CBUS_BITBANG_WR = $12;  //  Bit-bang write strobe
    FT_X_SERIES_CBUS_BITBANG_RD = $13;  //  Bit-bang read strobe
    FT_X_SERIES_CBUS_TIMESTAMP = $14; //  Toggle output when a USB SOF token is received
    FT_X_SERIES_CBUS_KEEP_AWAKE = $15;  //

// Output drive current options for FT2232H, FT4232H and FT232H
    FT_DriveCurrent_4mA = 4;
    FT_DriveCurrent_8mA = 8;
    FT_DriveCurrent_12mA = 12;
    FT_DriveCurrent_16mA = 16;
    FT_DriveCurrent_Default = FT_DriveCurrent_4mA;

// Driver types (except for FT232R, where these values are reversed!)
    FT_DRIVER_TYPE_D2XX = 0;
    FT_DRIVER_TYPE_VCP  = 1;

// Modem Status
    CTS = $10;
    DSR = $20;
    RI = $40;
    DCD = $80;

// IO Buffer Sizes
    FT_In_Buffer_Size = $10000;    // 64k
    FT_In_Buffer_Index = FT_In_Buffer_Size - 1;
    FT_Out_Buffer_Size = $10000;    // 64k
    FT_Out_Buffer_Index = FT_Out_Buffer_Size - 1;

// DLL Name
    FT_DLL_Name = 'FTD2XX.DLL';


var
// Declare Input and Output Buffers
   FT_In_Buffer : array[0..FT_In_Buffer_Index] of Byte;
   FT_Out_Buffer : array[0..FT_Out_Buffer_Index] of Byte;
// A variable used to detect time-outs
// Attach a timer to the main project form
// which decrements this every 10mS if
// FT_TimeOut_Count <> 0
   FT_TimeOut_Count : Integer = 0;
// Used to determine how many bytes were
// actually received by FT_Read_Device_All
// in the case of a time-out
   FT_All_Bytes_Received : Integer = 0;
   FT_IO_Status : FT_Result = FT_OK;
// Used By FT_ListDevices
   FT_Device_Count : DWord;
   FT_Device_String_Buffer : array [1..50] of AnsiChar;
   FT_Device_String : string;
   FT_Device_Location : DWord;
   USB_Device_Info_Node : FT_Device_Info_Node;
   FT_Event_Handle : THandle;


implementation

//Classic functions
function FT_GetNumDevices(pvArg1: Pointer; pvArg2: Pointer; dwFlags: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_ListDevices';
function FT_ListDevices(pvArg1: DWord; pvArg2: Pointer; dwFlags: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_ListDevices';
function FT_Open(Index: Integer; ftHandle: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_Open';
function FT_OpenEx(pvArg1: Pointer; dwFlags: DWord; ftHandle: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_OpenEx';
function FT_OpenByLocation(pvArg1: DWord; dwFlags: DWord; ftHandle: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_OpenEx';
function FT_Close(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_Close';
function FT_Read(ftHandle: TFT_Handle; FTInBuf: Pointer; BytesToRead: LongInt; ResultPtr: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_Read';
function FT_Write(ftHandle: TFT_Handle; FTOutBuf: Pointer; BytesToWrite: LongInt; ResultPtr: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_Write';
function FT_ResetDevice(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_ResetDevice';
function FT_SetBaudRate(ftHandle: TFT_Handle; BaudRate: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetBaudRate';
function FT_SetDivisor(ftHandle: TFT_Handle; Divisor: Word): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetDivisor';
function FT_SetDataCharacteristics(ftHandle: TFT_Handle; WordLength, StopBits, Parity: Byte): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetDataCharacteristics';
function FT_SetFlowControl(ftHandle: TFT_Handle; FlowControl: Word; XonChar, XoffChar: Byte): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetFlowControl';
function FT_SetDtr(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetDtr';
function FT_ClrDtr(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_ClrDtr';
function FT_SetRts(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetRts';
function FT_ClrRts(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_ClrRts';
function FT_GetModemStatus(ftHandle: TFT_Handle; ModemStatus: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetModemStatus';
function FT_SetChars(ftHandle: TFT_Handle; EventChar, EventCharEnabled, ErrorChar, ErrorCharEnabled: Byte): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetChars';
function FT_Purge(ftHandle: TFT_Handle; Mask: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_Purge';
function FT_SetTimeouts(ftHandle: TFT_Handle; ReadTimeOut, WriteTimeOut: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetTimeouts';
function FT_GetQueueStatus(ftHandle: TFT_Handle; RxBytes: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetQueueStatus';
function FT_SetBreakOn(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetBreakOn';
function FT_SetBreakOff(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetBreakOff';
function FT_GetStatus(ftHandle: TFT_Handle; RxBytes, TxBytes, EventStatus: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetStatus';
function FT_SetEventNotification(ftHandle: TFT_Handle; EventMask: DWord; pvArgs: THandle): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetEventNotification';
function FT_GetDeviceInfo(ftHandle: TFT_Handle; DevType, ID, SerNum, Desc, pvDummy: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetDeviceInfo';
function FT_SetResetPipeRetryCount(ftHandle: TFT_Handle; RetryCount: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetResetPipeRetryCount';
function FT_StopInTask(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_StopInTask';
function FT_RestartInTask(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_RestartInTask';
function FT_ResetPort(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_ResetPort';
function FT_CyclePort(ftHandle: TFT_Handle): FT_Result; stdcall; external 'FTD2XX.DLL' name 'FT_CyclePort';
function FT_CreateDeviceInfoList(NumDevs: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_CreateDeviceInfoList';
function FT_GetDeviceInfoList(pFT_Device_Info_List: Pointer; NumDevs: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetDeviceInfoList';
function FT_GetDeviceInfoDetail(Index: DWord; Flags, DevType, ID, LocID, SerialNumber, Description, DevHandle: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetDeviceInfoDetail';
function FT_GetDriverVersion(ftHandle: TFT_Handle; DrVersion: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetDriverVersion';
function FT_GetLibraryVersion(LbVersion: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetLibraryVersion';
function FT_Rescan: FT_Result; stdcall; external FT_DLL_Name name 'FT_Rescan';
function FT_Reload(VID: Word; PID: Word): FT_Result; stdcall; external FT_DLL_Name name 'FT_Reload';
function FT_GetComPortNumber(ftHandle: TFT_Handle; ComPortNumber: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetComPortNumber';
function FT_SetDeadmanTimeout(ftHandle: TFT_Handle; DeadmanTimeout: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetDeadmanTimeout';
function FT_IoCtl(ftHandle: TFT_Handle; nIoControlCode: DWord; pInBuf: Pointer; nInBufSize: DWord; pOutBuf: Pointer; nOutBufSize: DWord;
  pdwBytesReturned: Pointer; p_Overlapped: POverlapped): FT_Result; stdcall; external FT_DLL_Name name 'FT_IoCtl';
function FT_SetWaitMask(ftHandle: TFT_Handle; MaskDWord: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetWaitMask';
function FT_WaitOnMask(ftHandle: TFT_Handle; pMaskDWord: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_WaitOnMask';
function FT_GetEventStatus(ftHandle: TFT_Handle; pEventDWord: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetEventStatus';

// EEPROM functions
function FT_EE_Read(ftHandle: TFT_Handle; pEEData: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_EE_Read';
function FT_EE_ReadEx(ftHandle: TFT_Handle; pEEData: Pointer; Manufacturer, ManufacturerID, Description, SerialNumber: PAnsiChar): FT_Result; stdcall; external FT_DLL_Name name 'FT_EE_ReadEx';
function FT_EE_Program(ftHandle: TFT_Handle; pEEData: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_EE_Program';
function FT_EE_ProgramEx(ftHandle: TFT_Handle; pEEData: Pointer; Manufacturer, ManufacturerID, Description, SerialNumber: PAnsiChar): FT_Result; stdcall; external FT_DLL_Name name 'FT_EE_ProgramEx';
function FT_EE_UARead(ftHandle: TFT_Handle; Data: Pointer; DataLen: DWord; BytesRead: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_EE_UARead';
function FT_EE_UAWrite(ftHandle: TFT_Handle; Data: Pointer; DataLen: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_EE_UAWrite';
function FT_EE_UASize(ftHandle: TFT_Handle; UASize: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_EE_UASize';
function FT_EEPROM_Read(ftHandle: TFT_Handle; Data: Pointer; DataSize: DWord; Manufacturer, ManufacturerID, Description, SerialNumber: PAnsiChar): FT_Result; stdcall; external FT_DLL_Name name 'FT_EEPROM_Read';
function FT_EEPROM_Program(ftHandle: TFT_Handle; Data: Pointer; DataSize: DWord; Manufacturer, ManufacturerID, Description, SerialNumber: PAnsiChar): FT_Result; stdcall; external FT_DLL_Name name 'FT_EEPROM_Program';
// EEPROM primitives - you need an NDA for EEPROM checksum
function FT_ReadEE(ftHandle: TFT_Handle; WordAddr: DWord; WordRead: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_ReadEE';
function FT_WriteEE(ftHandle: TFT_Handle; WordAddr: DWord; WordData: Word): FT_Result; stdcall; external FT_DLL_Name name 'FT_WriteEE';
function FT_EraseEE(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_EraseEE';

function FT_GetQueueStatusEx(ftHandle: TFT_Handle; RxBytes: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetQueueStatusEx';
function FT_ComPortIdle(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_ComPortIdle';
function FT_ComPortCancelIdle(ftHandle: TFT_Handle): FT_Result; stdcall; external FT_DLL_Name name 'FT_ComPortCancelIdle';

// FT2232H, FT4232H, FT232R, FT245R, FT2232, FT232B and FT245B Extended API Functions
function FT_GetLatencyTimer(ftHandle: TFT_Handle; Latency: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetLatencyTimer';
function FT_SetLatencyTimer(ftHandle: TFT_Handle; Latency: Byte): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetLatencyTimer';
function FT_GetBitMode(ftHandle: TFT_Handle; BitMode: Pointer): FT_Result; stdcall; external FT_DLL_Name name 'FT_GetBitMode';
function FT_SetBitMode(ftHandle: TFT_Handle; Mask, Enable: Byte): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetBitMode';
function FT_SetUSBParameters(ftHandle: TFT_Handle; InSize, OutSize: DWord): FT_Result; stdcall; external FT_DLL_Name name 'FT_SetUSBParameters';

procedure FT_Error_Report(ErrStr: string; PortStatus: Integer);
var
  Str: string;
begin
  if not FT_Enable_Error_Report then
    Exit;
  if PortStatus = FT_OK then
    Exit;
  case PortStatus of
    FT_INVALID_HANDLE : Str := ErrStr+' - Invalid handle...';
    FT_DEVICE_NOT_FOUND : Str := ErrStr+' - Device not found...';
    FT_DEVICE_NOT_OPENED : Str := ErrStr+' - Device not opened...';
    FT_IO_ERROR : Str := ErrStr+' - General IO error...';
    FT_INSUFFICIENT_RESOURCES : Str := ErrStr+' - Insufficient resources...';
    FT_INVALID_PARAMETER : Str := ErrStr+' - Invalid parameter...';
    FT_INVALID_BAUD_RATE : Str := ErrStr+' - Invalid baud rate...';
    FT_DEVICE_NOT_OPENED_FOR_ERASE : Str := ErrStr+' Device not opened for erase...';
    FT_DEVICE_NOT_OPENED_FOR_WRITE : Str := ErrStr+' Device not opened for write...';
    FT_FAILED_TO_WRITE_DEVICE : Str := ErrStr+' - Failed to write device...';
    FT_EEPROM_READ_FAILED : Str := ErrStr+' - EEPROM read failed...';
    FT_EEPROM_WRITE_FAILED : Str := ErrStr+' - EEPROM write failed...';
    FT_EEPROM_ERASE_FAILED : Str := ErrStr+' - EEPROM erase failed...';
    FT_EEPROM_NOT_PRESENT : Str := ErrStr+' - EEPROM not present...';
    FT_EEPROM_NOT_PROGRAMMED : Str := ErrStr+' - EEPROM not programmed...';
    FT_INVALID_ARGS : Str := ErrStr+' - Invalid arguments...';
    FT_NOT_SUPPORTED : Str := ErrStr+' - Function not supported...';
    FT_OTHER_ERROR : Str := ErrStr+' - Other error ...';
    FT_DEVICE_LIST_NOT_READY : Str := ErrStr+' - Device list not ready...';
  end;
  MessageDlg(Str, mtError, [mbOk], 0);
end;

function GetDeviceString: string;
var
  I: Integer;
begin
  Result := '';
  I := 1;
  FT_Device_String_Buffer[50] := Chr(0); // Just in case !
  while FT_Device_String_Buffer[I] <> Chr(0) do
  begin
    Result := Result + Char(FT_Device_String_Buffer[I]);
    Inc(I);
  end;
end;

procedure SetDeviceString(S: string);
var
  I, L: Integer;
begin
  FT_Device_String_Buffer[1] := Chr(0);
  L := Length(S);
  if L > 49 then
    L := 49;
  if L = 0 then
    Exit;
  for I := 1 to L do
    FT_Device_String_Buffer[I] := AnsiChar(S[I]);
  FT_Device_String_Buffer[L+1] := Chr(0);
end;

// FTD2XX functions from here

function GetFTDeviceCount: FT_Result;
begin
  Result := FT_GetNumDevices(@FT_Device_Count, nil, FT_LIST_NUMBER_ONLY);
  if Result <> FT_OK then
    FT_Error_Report('GetFTDeviceCount ', Result);
end;

function GetFTDeviceSerialNo(DeviceIndex: DWord): FT_Result;
begin
  Result := FT_ListDevices(DeviceIndex, @SerialNumber, (FT_OPEN_BY_SERIAL_NUMBER or FT_LIST_BY_INDEX));
  if Result = FT_OK then
    FT_Device_String := string(SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('GetFTDeviceSerialNo ', Result);
end;

function GetFTDeviceDescription(DeviceIndex: DWord): FT_Result;
begin
  Result := FT_ListDevices(DeviceIndex, @Description, (FT_OPEN_BY_DESCRIPTION or FT_LIST_BY_INDEX));
  if Result = FT_OK then
    FT_Device_String := string(Description);
  if Result <> FT_OK then
    FT_Error_Report('GetFTDeviceDescription ', Result);
end;

function GetFTDeviceLocation(DeviceIndex: DWord): FT_Result;
begin
  Result := FT_ListDevices(DeviceIndex, @LocID, (FT_OPEN_BY_LOCATION or FT_LIST_BY_INDEX));
  if Result = FT_OK then
    FT_Device_Location := LocID;
  if Result <> FT_OK then
    FT_Error_Report('GetFTDeviceLocation ', Result);
end;

function Open_USB_Device: FT_Result;
var
  DevIndex: DWord;
begin
  DevIndex := 0;
  Result := FT_Open(DevIndex, @FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_Open ', Result);
end;

function Open_USB_Device_By_Serial_Number(Serial_Number: string): FT_Result;
begin
  SetDeviceString(Serial_Number);
  Result := FT_OpenEx(@FT_Device_String_Buffer, FT_OPEN_BY_SERIAL_NUMBER, @FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('Open_USB_Device_By_Serial_Number ', Result);
end;

function Open_USB_Device_By_Device_Description(Device_Description: string): FT_Result;
begin
  SetDeviceString(Device_Description);
  Result := FT_OpenEx(@FT_Device_String_Buffer, FT_OPEN_BY_DESCRIPTION, @FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('Open_USB_Device_By_Device_Description ', Result);
end;

function Open_USB_Device_By_Device_Location(Location: DWord): FT_Result;
begin
  Result := FT_OpenByLocation(Location, FT_OPEN_BY_LOCATION, @FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('Open_USB_Device_By_Device_Location ', Result);
end;

function Close_USB_Device: FT_Result;
begin
  Result := FT_Close(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_Close ', Result);
end;

function Read_USB_Device_Buffer(Read_Count: Integer): Integer;
// Reads Read_Count Bytes (or less) from the USB device to the FT_In_Buffer
// Function returns the number of bytes actually received  which may range from zero
// to the actual number of bytes requested, depending on how many have been received
// at the time of the request + the read timeout value.
var
  Read_Result: Integer;
begin
  if (Read_Count = 1) then
  begin
    Read_Result := Read_Count;
  end;
  FT_IO_Status := FT_Read(FT_Handle, @FT_In_Buffer, Read_Count, @Read_Result);
  if FT_IO_Status <> FT_OK then
    FT_Error_Report('FT_Read', FT_IO_Status);
  Result := Read_Result;
end;

function Write_USB_Device_Buffer(Write_Count: Integer): Integer;
// Writes Write_Count Bytes from FT_Out_Buffer to the USB device
// Function returns the number of bytes actually sent
// In this example, Write_Count should be 32k bytes max
var
  Write_Result: Integer;
begin
  FT_IO_Status := FT_Write(FT_Handle, @FT_Out_Buffer, Write_Count, @Write_Result);
  if FT_IO_Status <> FT_OK then
    FT_Error_Report('FT_Write', FT_IO_Status);
  Result := Write_Result;
end;

function Reset_USB_Device: FT_Result;
begin
  Result := FT_ResetDevice(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_ResetDevice ', Result);
end;

function Set_USB_Device_BaudRate: FT_Result;
begin
  Result := FT_SetBaudRate(FT_Handle, FT_Current_Baud);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetBaudRate ', Result);
end;

function Set_USB_Device_BaudRate_Divisor(Divisor: DWord): FT_Result;
begin
  Result := FT_SetDivisor(FT_Handle, Divisor);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetDivisor ', Result);
end;

function Set_USB_Device_DataCharacteristics: FT_Result;
begin
  Result := FT_SetDataCharacteristics(FT_Handle, FT_Current_DataBits, FT_Current_StopBits, FT_Current_Parity);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetDataCharacteristics ', Result);
end;

function Set_USB_Device_FlowControl: FT_Result;
begin
  Result := FT_SetFlowControl(FT_Handle, FT_Current_FlowControl, FT_XON_Value, FT_XOFF_Value);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetFlowControl ', Result);
end;

function Set_USB_Device_RTS: FT_Result;
begin
  Result := FT_SetRts(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetRTS ', Result);
end;

function Clr_USB_Device_RTS: FT_Result;
begin
  Result := FT_ClrRts(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_ClrRTS ', Result);
end;

function Set_USB_Device_DTR: FT_Result;
begin
  Result := FT_SetDtr(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetDTR ', Result);
end;

function Clr_USB_Device_DTR: FT_Result;
begin
  Result := FT_ClrDtr(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_ClrDTR ', Result);
end;

function Get_USB_Device_ModemStatus: FT_Result;
begin
  Result := FT_GetModemStatus(FT_Handle, @FT_Modem_Status);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetModemStatus ', Result);
end;

function Set_USB_Device_Chars: FT_Result;
var
  Events_On, Errors_On: Byte;
begin
  if FT_Event_On then
    Events_On := 1
  else
    Events_On := 0;
  if FT_Error_On then
    Errors_On := 1
  else
    Errors_On := 0;
  Result := FT_SetChars(FT_Handle, FT_EVENT_Value, Events_On, FT_ERROR_Value, Errors_On);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetChars ', Result);
end;

function Purge_USB_Device_Out: FT_Result;
begin
  Result := FT_Purge(FT_Handle, FT_PURGE_RX);
  if Result <> FT_OK then
    FT_Error_Report('FT_Purge RX ', Result);
end;

function Purge_USB_Device_In: FT_Result;
begin
  Result := FT_Purge(FT_Handle, FT_PURGE_TX);
  if Result <> FT_OK then
    FT_Error_Report('FT_Purge TX ', Result);
end;

function Set_USB_Device_TimeOuts(ReadTimeOut, WriteTimeOut: DWord): FT_Result;
begin
  Result := FT_SetTimeouts(FT_Handle, ReadTimeOut, WriteTimeOut);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetTimeouts ', Result);
end;

function Get_USB_Device_QueueStatus: FT_Result;
begin
  Result := FT_GetQueueStatus(FT_Handle, @FT_Q_Bytes);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetQueueStatus ', Result);
end;

function Set_USB_Device_Break_On: FT_Result;
begin
  Result := FT_SetBreakOn(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetBreakOn ', Result);
end;

function Set_USB_Device_Break_Off: FT_Result;
begin
  Result := FT_SetBreakOff(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetBreakOff ', Result);
end;

function Get_USB_Device_Status: FT_Result;
begin
  Result := FT_GetStatus(FT_Handle, @FT_Q_Bytes, @FT_TxQ_Bytes, @FT_Event_Status);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetStatus ', Result);
end;

function Set_USB_Device_Event_Notification(EventMask: DWord): FT_Result;
begin
  Result := FT_SetEventNotification(FT_Handle, EventMask, FT_Event_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetEventNotification ', Result);
end;

function USB_FT_GetDeviceInfo(var DevType, ID: DWord; var SerialNumber, Description: array of AnsiChar): FT_Result;
begin
  Result := FT_GetDeviceInfo(FT_Handle, @DevType, @ID, @SerialNumber, @Description, nil);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetDeviceInfo ', Result);
end;

function Set_USB_Device_Reset_Pipe_Retry_Count(RetryCount: DWord): FT_Result;
begin
  Result := FT_SetResetPipeRetryCount(FT_Handle, RetryCount);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetResetPipeRetryCount ', Result);
end;

function Stop_USB_Device_InTask: FT_Result;
begin
  Result := FT_StopInTask(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_StopInTask ', Result);
end;

function Restart_USB_Device_InTask: FT_Result;
begin
  Result := FT_RestartInTask(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_RestartInTask ', Result);
end;

function Reset_USB_Port: FT_Result;
begin
  Result := FT_ResetPort(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_ResetPort ', Result);
end;

function Cycle_USB_Port: FT_Result;
begin
  Result := FT_CyclePort(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_CyclePort ', Result);
end;

function Rescan_USB_Devices: FT_Result;
begin
  Result := FT_Rescan;
  if Result <> FT_OK then
    FT_Error_Report('FT_Rescan ', Result);
end;

function Reload_USB_Devices(VID, PID: Word): FT_Result;
begin
  Result := FT_Reload(VID, PID);
  if Result <> FT_OK then
    FT_Error_Report('FT_Reload ', Result);
end;

function USB_GetComPortNumber(var ComPortNumber: Integer): FT_Result;
begin
  Result := FT_GetComPortNumber(FT_Handle, @ComPortNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetComPortNumber ', Result);
end;

function Create_USB_Device_List: FT_Result;
begin
  Result := FT_CreateDeviceInfoList(@FT_Device_Count);
  if Result <> FT_OK then
    FT_Error_Report('FT_CreateDeviceInfoList ', Result);
end;

function Get_USB_Device_List: FT_Result;
begin
  SetLength(FT_DeviceInfoList, FT_Device_Count);
  Result := FT_GetDeviceInfoList(FT_DeviceInfoList, @FT_Device_Count);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetDeviceInfoList ', Result);
end;

function Get_USB_Device_List_Detail(Index: DWord): FT_Result;
begin
  // Initialise structure
  USB_Device_Info_Node.Flags := 0;
  USB_Device_Info_Node.DeviceType := 0;
  USB_Device_Info_Node.ID := 0;
  USB_Device_Info_Node.LocID := 0;
  USB_Device_Info_Node.SerialNumber := '';
  USB_Device_Info_Node.Description := '';
  USB_Device_Info_Node.DeviceHandle := 0;
  Result := FT_GetDeviceInfoDetail(Index, @USB_Device_Info_Node.Flags, @USB_Device_Info_Node.DeviceType,
    @USB_Device_Info_Node.ID, @USB_Device_Info_Node.LocID, @USB_Device_Info_Node.SerialNumber,
    @USB_Device_Info_Node.Description, @USB_Device_Info_Node.DeviceHandle);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetDeviceInfoListDetail ', Result);
end;

function Get_USB_Driver_Version(var DrVersion: DWord): FT_Result;
begin
  Result := FT_GetDriverVersion(FT_Handle, @DrVersion);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetDriverVersion ', Result);
end;

function Get_USB_Library_Version(var LbVersion: DWord): FT_Result;
begin
  Result := FT_GetLibraryVersion(@LbVersion);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetLibraryVersion ', Result);
end;

function USB_SetDeadmanTimeout(DeadmanTimeout: DWord): FT_Result;
begin
  Result := FT_SetDeadmanTimeout(FT_Handle, DeadmanTimeout);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetDeadmanTimeout ', Result);
end;

function USB_GetQueueStatusEx(var RxBytes: DWord): FT_Result;
begin
  Result := FT_GetQueueStatusEx(FT_Handle, @RxBytes);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetQueueStatusEx ', Result);
end;

function USB_ComPortIdle: FT_Result;
begin
  Result := FT_ComPortIdle(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_ComPortIdle ', Result);
end;

function USB_ComPortCancelIdle: FT_Result;
begin
  Result := FT_ComPortCancelIdle(FT_Handle);
  if Result <> FT_OK then
    FT_Error_Report('FT_ComPortCancelIdle ', Result);
end;

// EEPROM functions
function USB_FT_EE_Read(FTversion: Byte): FT_Result;
begin
  with EEDataBuffer do
  begin
    Signature1 := 0;
    Signature2 := $FFFFFFFF;
    Version := FTversion; // 0 = A/B, 1 = 2C, 2 = R, 3 = 2H, 4 = 4H, 5 = H
    VendorID := 0;
    ProductID := 0;
    Manufacturer := D2XXUnit.Manufacturer;
    ManufacturerID := D2XXUnit.ManufacturerID;
    Description := D2XXUnit.Description;
    SerialNumber := D2XXUnit.SerialNumber;
    MaxPower := 0;
    PnP := 0;
    SelfPowered := 0;
    RemoteWakeup := 0;
    Rev4 := 0;
    IsoIn := 0;
    IsoOut := 0;
    PullDownEnable := 0;
    SerNumEnable := 0;
    USBVersionEnable := 0;
    USBVersion := 0;
    // FT2232C Extensions
    Rev5 := 0;
    IsoInA := 0;
    IsoInB := 0;
    IsoOutA := 0;
    IsoOutB := 0;
    PullDownEnable5 := 0;
    SerNumEnable5 := 0;
    USBVersionEnable5 := 0;
    USBVersion5 := 0;
    AIsHighCurrent := 0;
    BIsHighCurrent := 0;
    IFAIsFifo := 0;
    IFAIsFifoTar := 0;
    IFAIsFastSer := 0;
    AIsVCP := 0;
    IFBIsFifo := 0;
    IFBIsFifoTar := 0;
    IFBIsFastSer := 0;
    BIsVCP := 0;
    // FT232R extensions
    UseExtOsc := 0;
    HighDriveIOs := 0;
    EndpointSize := 0;
    PullDownEnableR := 0;
    SerNumEnableR := 0;
    InvertTXD := 0;
    InvertRXD := 0;
    InvertRTS := 0;
    InvertCTS := 0;
    InvertDTR := 0;
    InvertDSR := 0;
    InvertDCD := 0;
    InvertRI := 0;
    Cbus0 := 0;
    Cbus1 := 0;
    Cbus2 := 0;
    Cbus3 := 0;
    Cbus4 := 0;
    RIsD2XX := 0;
    // Rev 7 (FT2232H) extensions
    PullDownEnable7 := 0;
    SerNumEnable7 := 0;
    ALSlowSlew := 0;
    ALSchmittInput := 0;
    ALDriveCurrent := FT_DriveCurrent_Default;
    AHSlowSlew := 0;
    AHSchmittInput := 0;
    AHDriveCurrent := FT_DriveCurrent_Default;
    BLSlowSlew := 0;
    BLSchmittInput := 0;
    BLDriveCurrent := FT_DriveCurrent_Default;
    BHSlowSlew := 0;
    BHSchmittInput := 0;
    BHDriveCurrent := FT_DriveCurrent_Default;
    IFAIsFifo7 := 0;
    IFAIsFifoTar7 := 0;
    IFAIsFastSer7 := 0;
    AIsVCP7 := 0;
    IFBIsFifo7 := 0;
    IFBIsFifoTar7 := 0;
    IFBIsFastSer7 := 0;
    BIsVCP7 := 0;
    PowerSaveEnable := 0;
    // Rev 8 (FT4232H) extensions
    PullDownEnable8 := 0;
    SerNumEnable8 := 0;
    ASlowSlew := 0;
    ASchmittInput := 0;
    ADriveCurrent := FT_DriveCurrent_Default;
    BSlowSlew := 0;
    BSchmittInput := 0;
    BDriveCurrent := FT_DriveCurrent_Default;
    CSlowSlew := 0;
    CSchmittInput := 0;
    CDriveCurrent := FT_DriveCurrent_Default;
    DSlowSlew := 0;
    DSchmittInput := 0;
    DDriveCurrent := FT_DriveCurrent_Default;
    ARIIsTXDEN := 0;
    BRIIsTXDEN := 0;
    CRIIsTXDEN := 0;
    DRIIsTXDEN := 0;
    AIsVCP8 := 0;
    BIsVCP8 := 0;
    CIsVCP8 := 0;
    DIsVCP8 := 0;
    // Rev 9 (FT232H) extensions
    PullDownEnableH := 0;
    SerNumEnableH := 0;
    ACSlowSlewH := 0;
    ACSchmittInputH := 0;
    ACDriveCurrentH := FT_DriveCurrent_Default;
    ADSlowSlewH := 0;
    ADSchmittInputH := 0;
    ADDriveCurrentH := FT_DriveCurrent_Default;
    Cbus0H := 0;
    Cbus1H := 0;
    Cbus2H := 0;
    Cbus3H := 0;
    Cbus4H := 0;
    Cbus5H := 0;
    Cbus6H := 0;
    Cbus7H := 0;
    Cbus8H := 0;
    Cbus9H := 0;
    IsFifoH := 0;
    IsFifoTarH := 0;
    IsFastSerH := 0;
    IsFT1248H := 0;
    FT1248CpolH := 0;
    FT1248LsbH := 0;
    FT1248FlowControlH := 0;
    IsVCPH := 0;
    PowerSaveEnableH := 0;
  end;
  Result := FT_EE_Read(FT_Handle, @EEDataBuffer);
  if Result <> FT_OK then
    FT_Error_Report('FT_EE_Read ', Result);
end;

function USB_FT_AB_EE_Read: FT_Result;
// Read FT232A/B device EEPROM
begin
  Result := USB_FT_EE_Read(FT_VERSION_AB)
end;

function USB_FT_C_EE_Read: FT_Result;
// Read FT2232C device EEPROM
begin
  Result := USB_FT_EE_Read(FT_VERSION_2C)
end;

function USB_FT_R_EE_Read: FT_Result;
// Read FT232R device EEPROM
begin
  Result := USB_FT_EE_Read(FT_VERSION_R)
end;

function USB_FT_2H_EE_Read: FT_Result;
// Read FT2232H device EEPROM
begin
  Result := USB_FT_EE_Read(FT_VERSION_2H)
end;

function USB_FT_4H_EE_Read: FT_Result;
// Read FT4232H device EEPROM
begin
  Result := USB_FT_EE_Read(FT_VERSION_4H)
end;

function USB_FT_H_EE_Read: FT_Result;
// Read FT232H device EEPROM
begin
  Result := USB_FT_EE_Read(FT_VERSION_H)
end;

function USB_FT_EE_Program: FT_Result;
begin
  Result := FT_EE_Program(FT_Handle, @EEDataBuffer);
  if Result <> FT_OK then
    FT_Error_Report('USB_FT_EE_Program ', Result);
end;

function USB_FT_EE_UARead: FT_Result;
begin
  Result := FT_EE_UARead(FT_Handle, @UserData, 64, @FT_UA_Size);
  if Result <> FT_OK then
    FT_Error_Report('FT_EE_UARead ', Result);
end;

function USB_FT_EE_UAWrite: FT_Result;
begin
  Result := FT_EE_UAWrite(FT_Handle, @UserData, FT_UA_Size);
  if Result <> FT_OK then
    FT_Error_Report('FT_EE_UAWrite ', Result);
end;

function USB_FT_EE_UASize: FT_Result;
begin
  Result := FT_EE_UASize(FT_Handle, @FT_UA_Size);
  if Result <> FT_OK then
    FT_Error_Report('FT_EE_UASize ', Result);
end;

// EEPROM functions for all existing FTDI chipset

function FT_EEPROM_Read_232A(var Data: FT_EEPROM_232B): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_AM;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_232B(var Data: FT_EEPROM_232B): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_BM;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_2232C(var Data: FT_EEPROM_2232): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_2232C;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_232R(var Data: FT_EEPROM_232R): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_232R;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_2232H(var Data: FT_EEPROM_2232H): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_2232H;
  Data.ALDriveCurrent := FT_DriveCurrent_Default;
  Data.AHDriveCurrent := FT_DriveCurrent_Default;
  Data.BLDriveCurrent := FT_DriveCurrent_Default;
  Data.BHDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_4232H(var Data: FT_EEPROM_4232H): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_4232H;
  Data.ADriveCurrent := FT_DriveCurrent_Default;
  Data.BDriveCurrent := FT_DriveCurrent_Default;
  Data.CDriveCurrent := FT_DriveCurrent_Default;
  Data.DDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_232H(var Data: FT_EEPROM_232H): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_232H;
  Data.ACDriveCurrent := FT_DriveCurrent_Default;
  Data.ADDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_X_Series(var Data: FT_EEPROM_X_Series): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := FT_DEVICE_X_SERIES;
  Data.ACDriveCurrent := FT_DriveCurrent_Default;
  Data.ADDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_4222H(var Data: FT_EEPROM_4222H; variant: FT_Device): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.common.DeviceType := variant;
  Data.Revision := 'A';
  Data.Clock_Drive := FT_DriveCurrent_Default;
  Data.IO_Drive := FT_DriveCurrent_Default;
  Data.SlaveSelect_Drive := FT_DriveCurrent_Default;
  Data.GPIO0_Drive := FT_DriveCurrent_Default;
  Data.GPIO1_Drive := FT_DriveCurrent_Default;
  Data.GPIO2_Drive := FT_DriveCurrent_Default;
  Data.GPIO3_Drive := FT_DriveCurrent_Default;
  Data.BCD_Drive := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_2233HP(var Data: FT_EEPROM_2233HP): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.ft2232h.common.DeviceType := FT_DEVICE_2233HP;
  Data.ft2232h.ALDriveCurrent := FT_DriveCurrent_Default;
  Data.ft2232h.AHDriveCurrent := FT_DriveCurrent_Default;
  Data.ft2232h.BLDriveCurrent := FT_DriveCurrent_Default;
  Data.ft2232h.BHDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_4233HP(var Data: FT_EEPROM_4233HP): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.ft4232h.common.DeviceType := FT_DEVICE_4233HP;
  Data.ft4232h.ADriveCurrent := FT_DriveCurrent_Default;
  Data.ft4232h.BDriveCurrent := FT_DriveCurrent_Default;
  Data.ft4232h.CDriveCurrent := FT_DriveCurrent_Default;
  Data.ft4232h.DDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_2232HP(var Data: FT_EEPROM_2232HP): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.ft2232h.common.DeviceType := FT_DEVICE_2232HP;
  Data.ft2232h.ALDriveCurrent := FT_DriveCurrent_Default;
  Data.ft2232h.AHDriveCurrent := FT_DriveCurrent_Default;
  Data.ft2232h.BLDriveCurrent := FT_DriveCurrent_Default;
  Data.ft2232h.BHDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_4232HP(var Data: FT_EEPROM_4232HP): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.ft4232h.common.DeviceType := FT_DEVICE_4232HP;
  Data.ft4232h.ADriveCurrent := FT_DriveCurrent_Default;
  Data.ft4232h.BDriveCurrent := FT_DriveCurrent_Default;
  Data.ft4232h.CDriveCurrent := FT_DriveCurrent_Default;
  Data.ft4232h.DDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_233HP(var Data: FT_EEPROM_233HP): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.ft232h.common.DeviceType := FT_DEVICE_233HP;
  Data.ft232h.ACDriveCurrent := FT_DriveCurrent_Default;
  Data.ft232h.ADDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Read_232HP(var Data: FT_EEPROM_232HP): FT_Result;
begin
  FillChar(Data, sizeof(Data), $00);
  Data.ft232h.common.DeviceType := FT_DEVICE_232HP;
  Data.ft232h.ACDriveCurrent := FT_DriveCurrent_Default;
  Data.ft232h.ADDriveCurrent := FT_DriveCurrent_Default;
  Result := FT_EEPROM_Read(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Read ', Result);
end;

function FT_EEPROM_Program_232A(var Data: FT_EEPROM_232B): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_AM;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_232B(var Data: FT_EEPROM_232B): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_BM;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_2232C(var Data: FT_EEPROM_2232): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_2232C;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_232R(var Data: FT_EEPROM_232R): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_232R;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_2232H(var Data: FT_EEPROM_2232H): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_2232H;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_4232H(var Data: FT_EEPROM_4232H): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_4232H;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_232H(var Data: FT_EEPROM_232H): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_232H;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_X_Series(var Data: FT_EEPROM_X_Series): FT_Result;
begin
  Data.common.DeviceType := FT_DEVICE_X_SERIES;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_4222H(var Data: FT_EEPROM_4222H; variant: FT_Device): FT_Result;
begin
  Data.common.DeviceType := variant;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_2233HP(var Data: FT_EEPROM_2233HP): FT_Result;
begin
  Data.ft2232h.common.DeviceType := FT_DEVICE_2233HP;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_4233HP(var Data: FT_EEPROM_4233HP): FT_Result;
begin
  Data.ft4232h.common.DeviceType := FT_DEVICE_4233HP;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_2232HP(var Data: FT_EEPROM_2232HP): FT_Result;
begin
  Data.ft2232h.common.DeviceType := FT_DEVICE_2232HP;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_4232HP(var Data: FT_EEPROM_4232HP): FT_Result;
begin
  Data.ft4232h.common.DeviceType := FT_DEVICE_4232HP;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_233HP(var Data: FT_EEPROM_233HP): FT_Result;
begin
  Data.ft232h.common.DeviceType := FT_DEVICE_233HP;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

function FT_EEPROM_Program_232HP(var Data: FT_EEPROM_232HP): FT_Result;
begin
  Data.ft232h.common.DeviceType := FT_DEVICE_232HP;
  Result := FT_EEPROM_Program(FT_Handle, @Data, sizeof(Data), @Manufacturer, @ManufacturerID, @Description, @SerialNumber);
  if Result <> FT_OK then
    FT_Error_Report('FT_EEPROM_Program ', Result);
end;

// EEPROM primitives - you need an NDA for EEPROM checksum

function USB_FT_ReadEE(WordAddr: DWord): FT_Result;
begin
  Result := FT_ReadEE(FT_Handle, WordAddr, @WordRead);
end;

function USB_FT_WriteEE(WordAddr: DWord; WordData: Word): FT_Result;
begin
  Result := FT_WriteEE(FT_Handle, WordAddr, WordData);
end;

function USB_FT_EraseEE: FT_Result;
begin
  Result := FT_EraseEE(FT_Handle);
end;

// FT2232C, FT232B and FT245B Extended API Functions

function Get_USB_Device_LatencyTimer: FT_Result;
begin
  Result := FT_GetLatencyTimer(FT_Handle, @FT_LatencyRd);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetLatencyTimer ', Result);
end;

function Set_USB_Device_LatencyTimer(Latency: Byte): FT_Result;
begin
  Result := FT_SetLatencyTimer(FT_Handle, Latency);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetLatencyTimer ', Result);
end;

function Get_USB_Device_BitMode(var BitMode: Byte): FT_Result;
begin
  Result := FT_GetBitMode(FT_Handle, @BitMode);
  if Result <> FT_OK then
    FT_Error_Report('FT_GetBitMode ', Result);
end;

function Set_USB_Device_BitMode(Mask, Enable: Byte): FT_Result;
begin
  Result := FT_SetBitMode(FT_Handle, Mask, Enable);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetBitMode ', Result);
end;

function Set_USB_Parameters(InSize, OutSize: DWord): FT_Result;
begin
  Result := FT_SetUSBParameters(FT_Handle, InSize, OutSize);
  if Result <> FT_OK then
    FT_Error_Report('FT_SetUSBParameters ', Result);
end;

end.
