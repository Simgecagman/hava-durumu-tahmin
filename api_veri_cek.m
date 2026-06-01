function v = api_veri_cek(lokasyon)
    % API_VERI_CEK WAQI sitesinden secilen sehrin hava durumunu ceker.
    % Eger internet baglantisi yoksa veya hata olusursa simule veri uretir.

    token = '14bc1df698758bc02ee5dea260784c8c6f80f439';
    url = ['https://api.waqi.info/feed/' lokasyon '/?token=' token];
    
    try
        % Web adresi yardimiyla verileri oku
        yanit = webread(url);
        
        % Donen cevabi kontrol et
        if strcmp(yanit.status, 'ok')
            v.sehir_adi = yanit.data.city.name;
            v.sicaklik = yanit.data.iaqi.t.v;
            v.nem = yanit.data.iaqi.h.v;
            v.ruzgar = yanit.data.iaqi.w.v;
            v.pm25 = yanit.data.iaqi.pm25.v;
        else
            error('Sehir bulunamadi.');
        end
    catch
        % Internet yoksa veya sehir hataliysa calisan kolay simule veri kismi
        v.sehir_adi = [upper(lokasyon) ' (Baglanti Yok - Simule)'];
        v.sicaklik = 22;
        v.nem = 50;
        v.ruzgar = 12;
        v.pm25 = 35;
    end
end
