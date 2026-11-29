//Driver Wishbone con bitacora: hace lo mismo que wb_driver, pero imprime cada acceso que termina (con UVM_LOW)
//Sirve para mostrar la fabrica: sin tocar el agente, un plusarg cambia el driver por este
//  make run SEED=1 ARGS="+uvm_set_type_override=wb_driver,wb_driver_log"
//el agente pide un wb_driver con type_id::create y la fabrica le entrega un wb_driver_log
class wb_driver_log extends wb_driver;

  `uvm_component_utils(wb_driver_log) //Registramos en la fabrica, sin esto el override no la encuentra

  //Se crea el constructor, igual que el del padre
  function new(string name = "wb_driver_log", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  //Hereda de wb_driver porque el acceso es el mismo, solo cambiamos drive_item:
  //hacemos el acceso igual que el padre (super.drive_item)
  //imprimimos lo que se hizo; en una lectura el item ya trae el dato que devolvio el DUT
  task drive_item(wb_item it);
    super.drive_item(it);
    `uvm_info("WB_DRV_LOG", it.convert2string(), UVM_LOW)
  endtask

endclass
