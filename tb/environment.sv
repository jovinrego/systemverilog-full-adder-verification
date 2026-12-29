//environment class
//include all lower classes
`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"

class environment;
  //create the lower components : gen, drv, mon, scb
  generator gen;
  driver drv;
  monitor mon;
  scoreboard scb;
  
  mailbox gen2drv;
  mailbox mon2scb;
  
  virtual intf vif;
  
  function new (virtual intf vif);//constructor of env
    this.vif = vif;
    $display("inside env's constructor");

    //creating mailbox
    gen2drv = new();
    mon2scb = new();
    
    //creating generator and driver and passing gen2drv mailbix
    gen = new(gen2drv);
    drv = new(vif, gen2drv);
   
     //creating monitor and scb and passing mon2scb mailbix
    mon = new(vif, mon2scb);
    scb = new(mon2scb);

  endfunction
  
  
  task test_run();
    $display("inside env's task");

    fork //start all together
      gen.main();
      drv.main();
      mon.main();
      scb.main();
    join 
  endtask
  
endclass