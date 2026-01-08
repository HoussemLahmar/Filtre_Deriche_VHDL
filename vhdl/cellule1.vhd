library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.fixed_pkg.all;

entity cellule1 is
   generic (
      N : integer
   );
   port (
      reset : in std_logic;
      clk : in std_logic;
      enable_in : in std_logic;
      gamma : in std_logic_vector( 2 downto 0);
      x : in std_logic_vector(N-1 downto 0);
      y : out std_logic_vector(N-1 downto 0);
      enable_out : out std_logic        
   );
end entity;

architecture a of cellule1 is

   signal gamma_fxd : ufixed(0+0-1 downto 0-3);
   
   signal x_fxd : ufixed(N+0-1 downto 0-0);
   signal y_fxd : ufixed(N+0-1 downto 0-0);

   signal A0 : ufixed(N+0-1 downto 0-0);
   signal A1 : ufixed(N+0-1 downto 0-0);
   signal A2 : ufixed(N+0-1 downto 0-0);
   signal A3 : ufixed(N+0-1 downto 0-0);
           
   signal B0 : ufixed(N+0-1 downto 0-1);
   signal B1 : ufixed(N+0-1 downto 0-1);
   signal B2 : ufixed(N+0-1 downto 0-0);
   signal B3 : ufixed(N+0-1 downto 0-0);
   
   signal C0 : ufixed(N+1-1 downto 0-1);
   signal C1 : ufixed(N+1-1 downto 0-0);
   
   signal D0 : ufixed(N+1-1 downto 0-2);
   signal D1 : ufixed(N+1-1 downto 0-2);

   signal E0 : ufixed(N+2-1 downto 0-2);
        
   signal F0 : ufixed(N+1-1 downto 0-3);
           
   signal G0 : ufixed(N+0-1 downto 0-0);

begin
   
   gamma_fxd <= to_ufixed(gamma,gamma_fxd);
   
   x_fxd <= to_ufixed(x,x_fxd);
   

   A0 <= x_fxd when gamma_fxd(-1) = '0' else y_fxd;
   A1 <= x_fxd when gamma_fxd(-2) = '0' else y_fxd;
   A2 <= x_fxd when gamma_fxd(-3) = '0' else y_fxd;
   A3 <= x_fxd;

   B0 <= resize (A0 ,B0'left,B0'right);
   B1 <= resize (shift_right(A1,1) ,B1'left,B1'right);
   B2 <= resize (A2 ,B2'left,B2'right);
   B3 <= resize (A3 ,B3'left,B3'right);

   C0 <= B0 + B1;
   C1 <= B2 + B3;

   D0 <= resize (C0 ,D0'left,D0'right);
   D1 <= resize (shift_right(C1,2) ,D1'left,D1'right);

   E0 <= D0 + D1;

   F0 <= resize (shift_right(E0,1) ,F0'left,F0'right);

   G0 <= F0 (N-1 downto 0);
   process(clk)
   begin
      if rising_edge(clk)
         then if (reset ='1') then y_fxd <= to_ufixed(0,y_fxd);
           elsif (enable_in='1') then y_fxd <= G0;
           end if;
      end if;
   end process;


   y <= to_slv(y_fxd);

   process(clk)
   begin
      if rising_edge(clk)
         then if (reset ='1')
                 then enable_out <= '0';
                 else enable_out <= enable_in;
              end if;
      end if;
   end process;


end a;