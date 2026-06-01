classdef HavaDurumuGUI < handle
    % HAVADURUMUGUI Kolay tasarimli, basit Hava Durumu Arayuzu.
    % Bu arayuz orta seviye bir ogrencinin kodlayabilecegi sadeliktedir.

    properties
        Figure
        SehirKutusu
        SorgulaButonu
        
        % Ekran Etiketleri (Yazilar)
        SehirLabel
        SicaklikLabel
        HissedilenLabel
        NemLabel
        RuzgarLabel
        PM25Label
        
        % Cizim Alanlari
        SicaklikEkseni
        KirlilikEkseni
    end

    methods
        function obj = HavaDurumuGUI()
            % 1. Pencereyi Olustur (Boyut: 750x500 piksel)
            obj.Figure = uifigure('Name', 'Kolay Hava Durumu Arayuzu v1.0', ...
                'Position', [150, 150, 750, 500]);
            
            % --- SOL TARAF: ARAMA VE BİLGİ ALANI ---
            uilabel(obj.Figure, 'Text', 'Sehir Adi Girin:', 'Position', [20, 440, 150, 22], ...
                'FontWeight', 'bold');
                
            obj.SehirKutusu = uieditfield(obj.Figure, 'text', ...
                'Position', [20, 410, 140, 30], 'Value', 'ordu');
            
            obj.SorgulaButonu = uibutton(obj.Figure, 'push', 'Text', 'Sorgula', ...
                'Position', [170, 410, 80, 30], ...
                'ButtonPushedFcn', @(~, ~) obj.sorgula());
                
            % Sonuc Yazilari
            obj.SehirLabel = uilabel(obj.Figure, 'Text', 'Sehir: --', ...
                'Position', [20, 350, 250, 30], 'FontSize', 14, 'FontWeight', 'bold');
                
            obj.SicaklikLabel = uilabel(obj.Figure, 'Text', 'Termometre Sicakligi: -- °C', ...
                'Position', [20, 310, 250, 22]);
                
            obj.HissedilenLabel = uilabel(obj.Figure, 'Text', 'Hissedilen: -- °C (Durum: --)', ...
                'Position', [20, 270, 250, 22]);
                
            obj.NemLabel = uilabel(obj.Figure, 'Text', 'Nem Orani: % --', ...
                'Position', [20, 230, 250, 22]);
                
            obj.RuzgarLabel = uilabel(obj.Figure, 'Text', 'Ruzgar Hizi: -- km/s', ...
                'Position', [20, 190, 250, 22]);
                
            obj.PM25Label = uilabel(obj.Figure, 'Text', 'PM2.5 Kirlilik: --', ...
                'Position', [20, 150, 250, 22]);
            
            % --- SAĞ TARAF: GRAFİK ALANLARI ---
            % Sıcaklık Ekseni
            obj.SicaklikEkseni = uiaxes(obj.Figure, 'Position', [290, 260, 430, 200]);
            title(obj.SicaklikEkseni, '5 Gunluk Sicaklik Tahmini');
            xlabel(obj.SicaklikEkseni, 'Gun');
            ylabel(obj.SicaklikEkseni, 'Sicaklik (°C)');
            
            % Kirlilik Ekseni
            obj.KirlilikEkseni = uiaxes(obj.Figure, 'Position', [290, 30, 430, 200]);
            title(obj.KirlilikEkseni, '5 Gunluk PM2.5 Hava Kirliligi Tahmini');
            xlabel(obj.KirlilikEkseni, 'Gun');
            ylabel(obj.KirlilikEkseni, 'PM2.5 Seviyesi');
            
            % Uygulama acildiginda otomatik ilk aramayi yap
            obj.sorgula();
        end
        
        function sorgula(obj)
            sehir = obj.SehirKutusu.Value;
            
            % 1. API fonksiyonunu cagir
            v = api_veri_cek(sehir);
            
            % 2. Hissedilen sicakligi hesaplat
            [hissedilen, durum] = meteoroloji_hesaplayici(v.sicaklik, v.nem, v.ruzgar);
            
            % 3. Ekrana verileri yazdir
            obj.SehirLabel.Text = ['Sehir: ' v.sehir_adi];
            obj.SicaklikLabel.Text = sprintf('Termometre Sicakligi: %.1f °C', v.sicaklik);
            obj.HissedilenLabel.Text = sprintf('Hissedilen: %.1f °C (%s)', hissedilen, durum);
            obj.NemLabel.Text = sprintf('Nem Orani: %%%.0f', v.nem);
            obj.RuzgarLabel.Text = sprintf('Ruzgar Hizi: %.1f km/s', v.ruzgar);
            obj.PM25Label.Text = sprintf('PM2.5 Kirlilik: %.1f', v.pm25);
            
            % 4. Gelecek 5 gunu tahmin ettir
            [t_sic, t_nem, t_ruz, t_pm25] = zaman_serisi_modeli(v);
            
            % 5. Sicaklik Grafigini Ciz
            gunler = 1:5;
            cla(obj.SicaklikEkseni);
            plot(obj.SicaklikEkseni, gunler, t_sic, '-o', 'LineWidth', 2, 'Color', [0.85 0.33 0.1]);
            obj.SicaklikEkseni.XTick = gunler;
            grid(obj.SicaklikEkseni, 'on');
            
            % 6. Kirlilik Grafigini Cubuk Grafik Olarak Ciz
            cla(obj.KirlilikEkseni);
            bar(obj.KirlilikEkseni, gunler, t_pm25, 'FaceColor', [0.2 0.6 0.5]);
            obj.KirlilikEkseni.XTick = gunler;
            grid(obj.KirlilikEkseni, 'on');
        end
    end
end
