uses crt;
const 
    stok = 20;
var
    total, bayar, harga, kembalian: longint;
    j, sisa: integer;
    c, o: char;
begin
    harga := 10000;
    repeat
        clrscr;
        writeln('[1] Hitung total harga barang');
        writeln('[2] Hitung Kembalian Pembayaran');
        writeln('[3] Cek status stok');
        writeln('[4] Keluar');
        writeln('--------------------------------------');
        write('Pilih opsi: ');
        readln(o);
        case o of
            '1':
            begin
                clrscr;
                write('Ingin beli berapa: ');
                readln(j);
                total := harga * j;
                writeln('----------------------');
                writeln('Total harga: ', total);
                while (true) do
                begin
                    write('Dibayar: ');
                    readln(bayar);
                    if (bayar >= total) then
                        break;
                end;
            end;
            '2':
            begin
                clrscr;
                kembalian := bayar - total;
                writeln('Kembalian sebanyak: ', kembalian);
            end;
            '3':
            begin
                sisa := stok - j;
                writeln('Stok tersedia: ', sisa);
                if (sisa >= 10) then
                    write('Aman')
                else
                    write('Menipis');
            end;
            '4':
            begin
                clrscr;
                writeln('Selamat beristirahat');
            end;
        end;
        while (true) do
        begin
            write('Ingin balik lagi [Y/T]? ');
            readln(c);
            if (c = 'Y') or (c = 'y') or (c = 'T') or (c = 't') then
                break;
        end;
    until (c = 'T') or (c = 't') or ((sisa = 0) and (o = '4'));
end.