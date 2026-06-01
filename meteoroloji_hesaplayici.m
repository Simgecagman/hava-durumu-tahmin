function [hissedilen, durum] = meteoroloji_hesaplayici(sicaklik, nem, ruzgar)
    % METEOROLOJI_HESAPLAYICI Sıcaklık, nem ve rüzgara göre basitçe hissedilen sıcaklık ve konfor durumunu hesaplar.
    
    if sicaklik > 26
        % Sicak havalarda nem sicakligi artirir
        hissedilen = sicaklik + (nem - 40) * 0.1;
    elseif sicaklik < 12
        % Soguk havalarda ruzgar usutur
        hissedilen = sicaklik - ruzgar * 0.15;
    else
        % Diger durumlarda hissedilen sicaklik termometre ile aynidir
        hissedilen = sicaklik;
    end
    
    % Hissedilen sicakliga gore basit bir durum adi belirleme
    if hissedilen < 10
        durum = 'Soguk';
    elseif hissedilen >= 10 && hissedilen < 20
        durum = 'Serin';
    elseif hissedilen >= 20 && hissedilen < 28
        durum = 'Iliman';
    else
        durum = 'Sicak';
    end
end
