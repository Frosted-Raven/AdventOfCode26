library IEEE;
    use IEEE.std_logic_1164.all;
    use IEEE.numeric_std.all;

entity ctr_unit is
   port (
     clk  : in std_logic;
     rst: in std_logic;
     pi: in std_logic;
     id_in : in unsigned(8 downto 0);

     po: out std_logic;
     out_s: out unsigned(8 downto 0)
);
end ctr_unit;

architecture AOC of ctr_unit is
  signal ack: std_logic;
  signal check: std_logic_vector(1 downto 0);
  signal id : unsigned(8 downto 0);
begin

  process(clk, rst)
  begin
    if (rst = '0') then
      id <= (others => '0');
      check  <= (others =>'0');
      ack <= '0';
    elsif (rising_edge(clk)) then
      check <= check(0) & pi;
      if(check(1) /= check(0)) then
        id <= id_in;
        ack <= not ack;
      end if;
    end if;
  end process;


  po <= ack;
  out_s <= id;
end AOC;
