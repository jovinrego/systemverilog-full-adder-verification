//driver class : take the mailbox info and put into DUT through interface

class driver;

  mailbox gen2drv;
  
    virtual intf vif; 
  function new (virtual intf vif, mailbox gen2drv);// constructor
    $display("inside driver's constructor");

    this.vif = vif;
    this.gen2drv = gen2drv;
  endfunction
  
  task main();
    $display("inside driver's task");

    repeat(4)
       
      begin
        transaction trans;
        
        gen2drv.get(trans);
        //convert the packet/transaction information into signal level
        vif.a <= trans.a;
        vif.b <= trans.b;
        vif.c <= trans.c;
      //  #10;
       // trans.sum <= vif.sum;
       // trans.carry <= vif.carry;
        
        trans.display("driver class signals");
      
      end
  endtask
endclass