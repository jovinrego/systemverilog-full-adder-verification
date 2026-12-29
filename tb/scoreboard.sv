//scoreboard class

class scoreboard;
  mailbox mon2scb; 
  
  function new (mailbox mon2scb);
   
    $display("inside scoreboard's constructor");

    this.mon2scb = mon2scb;
  endfunction
  
  task main();
   transaction trans;

    $display("inside scb's task");
    


    repeat (4)
     
     begin
     mon2scb.get(trans);
     trans.display("scoreboard signals");

        //reference module / golden dut
     if( ( ( trans.a ^ trans.b ^ trans.c) == trans.sum) && ((( trans.a & trans.b ) | ( trans.b & trans.c ) | ( trans.c & trans.a )) == trans.carry)) 
       
      $display("******* PASS *******");
        
      else
      $display("!!!!!!!! FAIL !!!!!!!!!!");     
      $display("//////////////////////////Trasaction Done////////////////////////////////");
      $display("                                                                          ");


      end
  endtask
  
endclass