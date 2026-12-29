// program test
`include "environment.sv"
program test(intf intff);
  //create the lower components : env
  environment env;
  
  initial begin
    $display("inside test's constructor");
    env = new(intff);// new is a constructor, creating object of environment
    env.test_run();
  end
  
endprogram
                         
               