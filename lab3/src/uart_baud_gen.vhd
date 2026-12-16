--------------------------------------------------------------------------------
-- Модуль      : uart_baud_gen
-- Призначення : Дільник тактової частоти для UART.
--               Формує однотактовий імпульс os_tick з частотою
--               BAUD_RATE * OVERSAMPLE (за замовчуванням 16x).
--               Передавач (Tx) відраховує 16 імпульсів на один біт,
--               приймач (Rx) використовує їх для пошуку середини біта.
--
-- Приклад     : CLK_FREQ = 16 МГц, BAUD_RATE = 38400, OVERSAMPLE = 16
--               DIVISOR = round(16e6 / (38400*16)) = 26
--               фактична швидкість = 16e6 / (26*16) = 38 462 бод (+0.16 %)
--------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity uart_baud_gen is
    generic (
        CLK_FREQ   : positive := 16_000_000;   -- частота системного такту, Гц
        BAUD_RATE  : positive := 38_400;      -- бажана баудова швидкість, біт/с
        OVERSAMPLE : positive := 16           -- коефіцієнт передискретизації
    );
    port (
        clk     : in  std_logic;   -- системний тактовий сигнал
        rst     : in  std_logic;   -- синхронне скидання, активний '1'
        os_tick : out std_logic    -- строб 1 такт тривалістю, BAUD*OVERSAMPLE Гц
    );
end entity uart_baud_gen;

architecture rtl of uart_baud_gen is
    -- Коефіцієнт ділення з округленням до найближчого цілого
    constant DIVISOR : positive :=
        (CLK_FREQ + (BAUD_RATE * OVERSAMPLE) / 2) / (BAUD_RATE * OVERSAMPLE);

    -- Лічильник тактів дільника: 0 .. DIVISOR-1
    signal cnt : natural range 0 to DIVISOR - 1 := 0;
begin

    -- Лічильник-дільник: коли досягає DIVISOR-1, обнуляється
    -- і видає один імпульс os_tick.
    divider : process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                cnt     <= 0;
                os_tick <= '0';
            elsif cnt = DIVISOR - 1 then
                cnt     <= 0;
                os_tick <= '1';
            else
                cnt     <= cnt + 1;
                os_tick <= '0';
            end if;
        end if;
    end process divider;

end architecture rtl;
