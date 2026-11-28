<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0">
    <title data-i18n-document-title="mobile.auth.loginTitle">登录</title>
    <script src="/new/login/jquery.min.js"></script>
    <script src="./static/utils.js?v=5"></script>
    <script src="./static/i18n.js?v=7"></script>
    <script src="/new/login/layer.js"></script>
    <link rel="stylesheet" href="/new/login/layer.css">
    <style>
        * { box-sizing: border-box; }
        html, body { margin: 0; min-height: 100%; background: #fff; color: #222; font-family: Arial, "Microsoft YaHei", sans-serif; }
        body { display: flex; justify-content: center; }
        .page { position: relative; width: 100%; max-width: 420px; min-height: 100vh; background: #fff; }
        .topbar {
            position: relative;
            height: 50px; display: flex; align-items: center; justify-content: center;
            font-size: 18px; font-weight: 700; border-top: 1px solid #ddd; border-bottom: 1px solid #e7e7e7;
            box-shadow: 0 2px 8px rgba(0,0,0,.12);
        }
        .lang-entry {
            position: absolute; right: 14px; top: 50%; transform: translateY(-50%);
            color: #1f7cff; font-size: 13px; font-weight: 600; text-decoration: none;
        }
        .page > .lang-entry { top: 25px; z-index: 2; }
        .brand { padding: 16px 28px 0; display: flex; align-items: center; justify-content: center; gap: 14px; }
        .ant-logo { position: relative; width: 66px; height: 66px; border-radius: 48% 52% 50% 50%; background: linear-gradient(145deg, #11a8ff, #166dff); }
        .ant-logo:before, .ant-logo:after { content: ""; position: absolute; width: 8px; height: 26px; border-radius: 8px; background: #16a8ff; top: -18px; }
        .ant-logo:before { left: 20px; transform: rotate(-18deg); }
        .ant-logo:after { right: 18px; transform: rotate(28deg); }
        .ant-logo span { position: absolute; right: 7px; top: 12px; width: 35px; height: 43px; border-radius: 50%; border: 3px solid rgba(255,255,255,.72); }
        .brand-text strong { display: block; font-size: 28px; line-height: 1; letter-spacing: 0; color: #3c3c3c; }
        .brand-text em { display: block; margin-top: 5px; font-style: normal; font-size: 28px; line-height: 1; font-weight: 700; color: #3c3c3c; }
        .form { padding: 0 30px; }
        .field { height: 48px; margin-bottom: 16px; border-radius: 26px; background: #f3f3f3; display: flex; align-items: center; overflow: hidden; }
        .field input { width: 100%; height: 100%; border: 0; outline: 0; background: transparent; padding: 0 21px; font-size: 15px; color: #333; }
        .field input::placeholder { color: #9a9a9a; }
        .captcha-field input { flex: 1; min-width: 0; }
        .captcha-img { width: 100px; height: 38px; margin-right: 9px; border-radius: 18px; object-fit: cover; cursor: pointer; background: #fff; }
        .submit {
            width: 100%; height: 52px; margin-top: 12px; border: 0; border-radius: 27px;
            background: #1f7cff; color: #fff; font-size: 17px; font-weight: 700;
            box-shadow: 0 10px 18px rgba(31,124,255,.28); cursor: pointer;
        }
        .switch { display: block; margin: 18px 0 36px; text-align: center; color: #1994ff; font-size: 14px; text-decoration: none; }
        .finance { margin-top: 4px; padding: 18px 24px 24px; border-top: 1px solid #f2f2f2; }
        .finance-head { display: flex; align-items: center; justify-content: center; gap: 12px; }
        .mascot { position: relative; width: 62px; height: 82px; }
        .mascot:before { content: ""; position: absolute; left: 19px; top: 18px; width: 32px; height: 32px; border-radius: 50%; background: #12a9de; box-shadow: 0 31px 0 #12a9de; }
        .mascot:after { content: ""; position: absolute; left: 27px; top: 25px; width: 18px; height: 10px; border-radius: 12px; background: #fff; box-shadow: -21px 29px 0 -8px #333, 21px 29px 0 -8px #333; }
        .finance-title strong { display: block; font-size: 31px; line-height: 1; color: #3a3a3a; font-weight: 700; }
        .finance-title em { display: block; margin-top: 4px; font-style: normal; font-size: 20px; line-height: 1; color: #333; font-weight: 700; }
        .finance-sub { margin-top: 12px; text-align: center; font-size: 12px; font-weight: 700; color: #333; }
        .partner-grid { margin-top: 13px; display: grid; grid-template-columns: repeat(4, 1fr); gap: 13px 10px; align-items: center; }
        .partner { display: flex; align-items: center; gap: 4px; color: #555; font-size: 11px; line-height: 1.05; white-space: nowrap; }
        .partner i { width: 24px; height: 24px; flex: 0 0 24px; border-radius: 7px; display: inline-flex; align-items: center; justify-content: center; color: #fff; font-style: normal; font-weight: 700; font-size: 15px; }
        .p1 i { background: #2187ff; } .p2 i { background: #4cc6d8; border-radius: 50%; } .p3 i { background: #238dff; } .p4 i { background: #14a1e5; }
        .p5 i { background: #2f97e8; } .p6 i { background: #f27a20; border-radius: 50%; } .p7 i { background: #ffb42b; border-radius: 50%; }
        @media (max-width: 360px) {
            .form { padding: 0 24px; }
            .brand { padding-top: 54px; }
            .brand-text strong, .brand-text em { font-size: 25px; }
            .partner-grid { grid-template-columns: repeat(3, 1fr); }
        }
    </style>
</head>
<body>
<main class="page">
    <a class="lang-entry" id="langEntry" href="./lang.html">中文</a>
    <header class="topbar" data-i18n="mobile.auth.loginTitle">登录</header>
    <section class="brand" aria-label="蚂蚁集团" data-i18n-aria-label="mobile.home.brandGroup">
        <img style="width: 70%;" src="/static/imgs/login-top.png" alt="">
    </section>
    <section class="form">
        <div class="field"><input id="account" type="text" autocomplete="username" placeholder="请输入用户名或手机号" data-i18n-placeholder="mobile.auth.accountPlaceholder"></div>
        <div class="field"><input id="password" type="password" autocomplete="current-password" placeholder="请输入密码" data-i18n-placeholder="mobile.auth.passwordPlaceholder"></div>
        <div class="field captcha-field">
            <input id="verify" type="text" maxlength="6" autocomplete="off" placeholder="验证码" data-i18n-placeholder="mobile.auth.captchaPlaceholder">
            <img id="captcha_img" class="captcha-img" alt="验证码" data-i18n-title="mobile.auth.captchaPlaceholder">
        </div>
        <button class="submit" id="login_btn" type="button" data-i18n="mobile.common.submit">提交</button>
        <a class="switch" href="./reg.html" data-i18n="mobile.auth.goRegister">没有账号，去注册</a>
    </section>
    <section class="finance" aria-label="蚂蚁金服" data-i18n-aria-label="mobile.home.title">
        <img style="width: 100%;" src="/static/imgs/login-bottom.png" alt="">
    </section>
</main>
<script>
    var captchaUniqid = '';
    var langNames = {
        zh: '中文',
        cht: '繁體',
        en: 'English',
        kor: '대한민국',
        jp: '日本語',
        xby: 'España',
        alb: 'عربي',
        de: 'Deutsch',
        fa: 'Français',
        lmny: 'România',
        ydl: 'Italia',
        tu: 'Türkiye',
        hl: 'Nederland',
        th: 'Thai',
        vie: 'Vietnam'
    };

    function updateLangEntry() {
        var lang = localStorage.getItem('lang') || (window.I18n && I18n.getLang ? I18n.getLang() : 'cht');
        $('#langEntry').text(langNames[lang] || lang);
    }

    function toast(message, callback) {
        if (window.layer && layer.msg) {
            layer.msg(message, { time: 1200 }, callback || function () {});
        } else {
            alert(message);
            if (callback) callback();
        }
    }

    function loadCaptcha() {
        $.ajax({
            url: '/index/login/captcha',
            type: 'GET',
            dataType: 'json',
            success: function (res) {
                if (res.code === 200 && res.data) {
                    captchaUniqid = res.data.uniqid;
                    $('#captcha_img').attr('src', withImageBase(res.data.image));
                    $('#verify').val('');
                }
            }
        });
    }

    $(function () {
        updateLangEntry();
        loadCaptcha();
        $('#captcha_img').on('click', loadCaptcha);

        $('#login_btn').on('click', function () {
            var account = $.trim($('#account').val());
            var password = $('#password').val();
            var verify = $.trim($('#verify').val());

            if (!account) return toast(I18n.t('mobile.auth.accountRequired'));
            if (!password) return toast(I18n.t('mobile.auth.passwordRequired'));
            if (!verify) return toast(I18n.t('mobile.auth.captchaRequired'));

            $.ajax({
                type: 'POST',
                url: '/index/login',
                dataType: 'json',
                data: {
                    phone: account,
                    password: password,
                    verify: verify,
                    uniqid: captchaUniqid
                },
                success: function (result) {
                    if (result.code === 200) {
                        var token = result.data && result.data.token;
                        if (token && token !== 'undefined') {
                            localStorage.setItem('token', token);
                        }
                        toast(result.msg || I18n.t('mobile.auth.loginSuccess'), function () {
                            window.location.href = './user.html';
                        });
                    } else {
                        toast(result.msg || I18n.t('mobile.auth.loginFailed'));
                        loadCaptcha();
                    }
                },
                error: function () {
                    toast(I18n.t('mobile.common.networkError'));
                    loadCaptcha();
                }
            });
        });
    });
</script>
</body>
</html>
