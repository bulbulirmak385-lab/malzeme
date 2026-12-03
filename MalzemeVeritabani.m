% =========================================================================
% Kırşehir Ahi Evran Üniversitesi - Makine Mühendisliği Bölümü
% Bilgisayar Programlama I – MATLAB - Ödev
%
% Öğrenci Adı Soyadı:Irmak Bülbül
% Öğrenci Numarası   :252527301
% =========================================================================
function MalzemeVeritabani()
% Malzeme Veritabanı: E (GPa), rho (kg/m3) girilir, E/rho (MJ/kg) hesaplanır.

malzemeler = {};   % Her satır: {ad, E, rho, E/rho}

% ---------------- Arayüz ----------------
fig = uifigure('Name', 'Malzeme Veritabanı', 'Position', [100 100 640 500]);

uilabel(fig, 'Position', [20 450 140 22], 'Text', 'Malzeme adı:');
edtAd = uieditfield(fig, 'text', 'Position', [170 450 200 22]);

uilabel(fig, 'Position', [20 415 140 22], 'Text', 'E (GPa):');
edtE = uieditfield(fig, 'numeric', 'Position', [170 415 200 22], 'Value', 0);

uilabel(fig, 'Position', [20 380 140 22], 'Text', 'ρ (kg/m³):');
edtRho = uieditfield(fig, 'numeric', 'Position', [170 380 200 22], 'Value', 0);

uibutton(fig, 'push', 'Text', 'Ekle', 'Position', [400 450 110 22], ...
    'ButtonPushedFcn', @(~,~) ekle());
uibutton(fig, 'push', 'Text', 'Örnek Verileri Yükle', 'Position', [400 415 150 22], ...
    'ButtonPushedFcn', @(~,~) ornekYukle());
uibutton(fig, 'push', 'Text', 'Temizle', 'Position', [400 380 110 22], ...
    'ButtonPushedFcn', @(~,~) temizle());

tbl = uitable(fig, 'Position', [20 90 600 270], ...
    'ColumnName', {'Malzeme', 'E (GPa)', 'ρ (kg/m³)', 'E/ρ (MJ/kg)'}, ...
    'ColumnWidth', {180, 120, 120, 140}, ...
    'RowName', {});

lblEn = uilabel(fig, 'Position', [20 40 600 30], 'FontSize', 15, ...
    'FontWeight', 'bold', 'Text', 'Henüz malzeme eklenmedi.');

% ---------------- Fonksiyonlar ----------------
    function ekle()
        ad  = strtrim(edtAd.Value);
        E   = edtE.Value;
        rho = edtRho.Value;

        if isempty(ad)
            uialert(fig, 'Malzeme adı boş olamaz!', 'Uyarı', 'Icon', 'warning');
            return
        end
        if isnan(E) || E <= 0
            uialert(fig, 'Elastisite modülü sıfırdan büyük olmalıdır!', 'Uyarı', 'Icon', 'warning');
            return
        end
        if isnan(rho) || rho <= 0
            uialert(fig, 'Yoğunluk sıfırdan büyük olmalıdır!', 'Uyarı', 'Icon', 'warning');
            return
        end

        ozgul = E * 1000 / rho;                    % MJ/kg
        malzemeler(end+1, :) = {ad, E, rho, ozgul};
        guncelle();

        edtAd.Value = '';
        edtE.Value = 0;
        edtRho.Value = 0;
    end

    function ornekYukle()
        veri = {'Çelik', 200, 7850; 'Alüminyum', 70, 2700; ...
            'Titanyum', 116, 4500; 'Bakır', 117, 8960};
        malzemeler = {};
        for k = 1:size(veri, 1)
            malzemeler(end+1, :) = {veri{k,1}, veri{k,2}, veri{k,3}, ...
                veri{k,2} * 1000 / veri{k,3}};
        end
        guncelle();
    end

    function temizle()
        malzemeler = {};
        guncelle();
    end

    function guncelle()
        if isempty(malzemeler)
            tbl.Data = {};
            lblEn.Text = 'Henüz malzeme eklenmedi.';
            return
        end
        goster = malzemeler;
        for k = 1:size(goster, 1)
            goster{k, 4} = round(goster{k, 4}, 3);   % sadece gösterim için
        end
        tbl.Data = goster;

        [enBuyuk, idx] = max(cell2mat(malzemeler(:, 4)));
        lblEn.Text = sprintf('Özgül rijitliği en yüksek malzeme: %s (%.3f MJ/kg)', ...
            malzemeler{idx, 1}, enBuyuk);
    end
end