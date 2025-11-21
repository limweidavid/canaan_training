class fifo_driver_callback extends uvm_callback;
  `uvm_object_utils(fifo_driver_callback)

  function new(string name = "fifo_driver_callback");
    super.new(name);
  endfunction

  virtual function void pre_drive_write(
    ref bit [`FIFO_DATA_WIDTH-1:0] data, 
    fifo_sequence_item req
  );
  endfunction

  virtual function void pre_drive_read(
    ref bit [`FIFO_DATA_WIDTH-1:0] data, 
    fifo_sequence_item req
  );
  endfunction

endclass
