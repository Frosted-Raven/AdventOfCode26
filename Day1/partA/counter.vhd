library IEEE;
   use IEEE.std_logic_1164.all;
   use IEEE.numeric_std.all;

entity counter is
   generic(
     NUM_BITS : natural := 9;
     COUNT_BITS : natural := 9
   );
   port(
     clk : in std_logic;
     rst : in std_logic;
     ctr_overide : in std_logic;
     ref : in unsigned(NUM_BITS-1 downto 0);

     total : out unsigned(COUNT_BITS-1 downto 0);
     val : out unsigned(NUM_BITS-1 downto 0);
     ctr_out : out std_logic;
     status  : out std_logic
   );
end counter;

architecture AOC of counter is
  signal count : unsigned(COUNT_BITS-1 downto 0);
  signal valu : unsigned(NUM_BITS-1 downto 0);
  signal ctr_stat, clk_tick, active, match : std_logic;
begin

  match <= '1' when ((count = ref) and (ctr_stat = '1')) else
           '0';
  active <= match or ctr_overide;
  clk_tick <= clk and active;

  process(rst, clk_tick)
  begin
    if(rst = '0') then
      count <= (others => '0');
      valu   <= (others => '0');
      ctr_stat <= '0';
    elsif(rising_edge(clk_tick)) then
      if(ctr_overide = '1') then
        valu <= ref;
        count <= to_unsigned(1, COUNT_BITS);
        ctr_stat <= '1';
      else
        count <= count + 1;
      end if;
    end if;
  end process;

  total <= count;
  ctr_out <= match;
  status <= ctr_stat;
  val <= valu;
end AOC;
