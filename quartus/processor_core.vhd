-- processor_core.vhd
-- Owner: M8   Name: Ziad Khairy
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity processor_core is
  port (
    clk        : in std_logic;
    a          : in std_logic_vector(3 downto 0);
    b          : in std_logic_vector(3 downto 0);
    opcode     : in std_logic_vector(3 downto 0);
    output_bus : out std_logic_vector(7 downto 0)
  );
end entity processor_core;

architecture structural of processor_core is
  signal alu_res : std_logic_vector(7 downto 0);
begin

  u_alu : entity work.alu
    port map (
      a      => a,
      b      => b,
      opcode => opcode,
      result => alu_res
    );

  -- Single rising-edge output register
  process (clk)
  begin
    if rising_edge(clk) then
      output_bus <= alu_res;
    end if;
  end process;

end architecture structural;
