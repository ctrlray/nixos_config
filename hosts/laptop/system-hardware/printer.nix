{ pkgs, ... }:

{
  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = [ pkgs.splix ];
  };

  # Samsung USB printer
  hardware.printers.ensurePrinters = [
    {
      name = "Samsung_ML-2160";
      deviceUri = "usb://Samsung/ML-2160%20Series?serial=5A00360054005600420038004700430041004600300030004100500057000000";
      model = "samsung/ml2160.ppd";
      ppdOptions = {
        PageSize = "A4";
      };
    }
  ];
}
