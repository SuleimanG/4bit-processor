-- alu_mux.vhd
-- Owner: M7   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity alu_mux is
  port (
    sel_arith : in std_logic;
    sel_rotr : in std_logic;
    sel_rotl : in std_logic;
    sel_merge : in std_logic;
    sel_shl : in std_logic;
    s : in std_logic_vector(3 downto 0);
    rotr : in std_logic_vector(3 downto 0);
    rotl : in std_logic_vector(3 downto 0);
    merge : in std_logic_vector(7 downto 0);
    shl : in std_logic_vector(7 downto 0);
    result : out std_logic_vector(7 downto 0)
  );
end entity alu_mux;

architecture structural of alu_mux is
begin
  -- TODO: M7 implements this block. Do NOT change the port list without telling the team.
end architecture structural;
