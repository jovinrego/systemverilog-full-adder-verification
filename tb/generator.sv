//Generator Class : we randomise trans signals and send to driver via mailbox
class generator;
  transaction trans;//
  
  mailbox gen2drv; 
  
  function new (mailbox gen2drv); //new is a constructor
    $display("inside generator's constructor");

    this.gen2drv = gen2drv;
  endfunction
  
  task main();
    $display("inside generators's task");

    repeat (4)
      begin
        trans=new(); //creating object of transaction class
        
        trans.randomize();
        
        trans.display("generator class signals");
        
        gen2drv.put(trans); 
      end
  endtask
  
endclass