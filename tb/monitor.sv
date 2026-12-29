//monitor class

class monitor;
  
  virtual intf vif;
  mailbox mon2scb;
  
  function new(virtual intf vif, mailbox mon2scb);
    $display("inside monitor's constructor");

    this.vif = vif;
    this.mon2scb=mon2scb;
  endfunction
  
  task main();
    $display("inside mobitor's task");

    repeat(4)
    #1
    begin
    transaction trans;
      trans = new(); 
    
    //sampling
    trans.a = vif.a;
    trans.b = vif.b;
    trans.c = vif.c;
    trans.sum = vif.sum;
    trans.carry = vif.carry;
    
    mon2scb.put(trans);
      
    trans.display("monitor class signals");
    #1;
      
    end
  endtask
  
endclass
    