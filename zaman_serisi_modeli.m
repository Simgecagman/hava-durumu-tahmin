function [tahmin_sicaklik, tahmin_nem, tahmin_ruzgar, tahmin_pm25] = zaman_serisi_modeli(v)
    % ZAMAN_SERISI_MODELI Baslangic degerlerinden baslayarak 5 gunluk basit rastgele tahminler yapar.
    
    tahmin_sicaklik = zeros(1, 5);
    tahmin_nem = zeros(1, 5);
    tahmin_ruzgar = zeros(1, 5);
    tahmin_pm25 = zeros(1, 5);
    
    % 1. gunun verileri API'den veya varsayilandan gelen anlik degerlerdir.
    tahmin_sicaklik(1) = v.sicaklik;
    tahmin_nem(1) = v.nem;
    tahmin_ruzgar(1) = v.ruzgar;
    tahmin_pm25(1) = v.pm25;
    
    % Dongu kurarak diger 4 gunu rastgele degisimlerle olusturuyoruz
    for i = 2:5
        % Sicakligi her adimda en fazla -2 ile +2 derece degistir
        tahmin_sicaklik(i) = tahmin_sicaklik(i-1) + (rand() * 4 - 2);
        
        % Nemi en fazla -10 ile +10 arasi degistir (yuzde 10-100 arasi kalmali)
        tahmin_nem(i) = tahmin_nem(i-1) + (rand() * 20 - 10);
        tahmin_nem(i) = max(10, min(100, tahmin_nem(i)));
        
        % Ruzgar hizini en fazla -3 ile +3 arasi degistir (eksiye dusmesin)
        tahmin_ruzgar(i) = tahmin_ruzgar(i-1) + (rand() * 6 - 3);
        tahmin_ruzgar(i) = max(0, tahmin_ruzgar(i));
        
        % Hava kirliligini en fazla -15 ile +15 degistir (eksiye dusmesin)
        tahmin_pm25(i) = tahmin_pm25(i-1) + (rand() * 30 - 15);
        tahmin_pm25(i) = max(5, tahmin_pm25(i));
    end
end
