Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14858.1796307008636417369
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 06:10:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=ev7eUueV;
 spf=pass (domain: tuxon.dev, ip: 209.85.221.53, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso11151987f8f.1
        for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 06:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796307007; x=1796911807; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fg1dWce1TTb+U4HauJp84cSYR9zszofEqnoWgDHS2s=;
        b=ev7eUueV0V3N7VDO//m2p/OT38pezdzGsKjTchzjdziFrPIWVwlOMD5ZjTLhy8Abqx
         1qML66ewczl3arDPm+8xVDvR/eWTMmCr2P6NYspb/PsUqq9IY50Z/Qg8DtV+vsSvSbsG
         hDv2ndSDUijiYLkAp3aKm7wQLEar7xSCMwNDCXRbr37NxRWkPtfeVVckH7F2FcsB4KMY
         3ecoLgpnWEBr1rzj54GkFWrkcDjbZSZakZ5/7z4LvoRWLLTzTEFF9rzokLtOuEji1/7Q
         n73tMWDU3gZcZEMebxab1yck4W3NYMpLQGgBnaHv4p5p/PFYxeOPfYfKs9vEuyCZqTeO
         vqPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307007; x=1796911807;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fg1dWce1TTb+U4HauJp84cSYR9zszofEqnoWgDHS2s=;
        b=wu7+9TUwNDZI+fcHLOAkrTNeChFbCiOK1VfEaQyHXnzCYHu/fnIpm8krp4AjCp0H3N
         IksyX6dwshCmh9Cuxj67+/61KvFSE2ETrc/xgrJM9R+8wQTmTrWzBXUumNOFJ60pylhl
         CqDcq0ec/vLBGa3ostUUreT6wldkmRPrdTpx0GyLEY1Y8kHk9aTofiH4O463dWigHrVH
         OnqNk8FvoEG5+qjEBmmnTxTJg6QR38TS0TnaPswdA4q+iETKc/zHiCdVmonNsSll9hLx
         NTiJa61kcAjJ5beO5yseRF98HoqUvRWHXNTgxKJTgeBKaY4ssFfdXsMUbFLupf/awptV
         2ldg==
X-Gm-Message-State: APuU4Z+Rs7zpGCAohfY5dW1OzBuEkOutqfzswpo2S7qPl4S14e2XJfx/
	Jf6iaWli6037OZ19ZrGMYh0IzFpUyjffUQsJUzK90+2CaS97lE2Lp2dGQGgA1xEU3Ok=
X-Gm-Gg: AZFdTZfJp+DOfNfET9Fy+lWQD3Ggug53874XR3KRUeX7/w0ii8RUGyh31yV++fGCQkK
	B7zwpqjPXePdL14co98AY/nUYmnfoFYYZr7sUM9Z/WWJgznyIPIrQJSmWcYAMGkPznCCkwTRL4w
	FA5ZPRpP5Qv5/0sAs0EqvNHQFGN7pq7rqwfJ0yoEig29Wla0odg2ICrJ5G3rLrnyHSQUEZ71z6l
	aGrwGheWHUZbsSCcjDX0KjRlzxqYHLiiYgPEh68R5A6zerOtjdVNwx3bIOLDpTxhccRLQQShpVP
	vgn+nkZ/aSMKwPCwgnDAIWndbNF06eWsXbcUn53f8Zq4ubOE3K8iMD+3tse6qyPLYBJCoaIkyw+
	nonHS5oc+APwOfCtL0u6GVEqaeZB8Ycfe6yWf+G+2kCITqHX0KnrgU2/j6t12Q1lJJ9FmIhG5O1
	TlWnyq9wALKF52hFA3E6H1iCetDeddVDTMXUHuHEunT9jvDlyfN3JyfWYn3xxBrqmBYeuKEbAnN
	N24KAzr7nNhics0EjN6VUDVnOZEfjL2k6EzSb3DR/OyVEFcge3EJUawes47EJfPhQzVLWg5i/He
	emuxzAVC7tQqXf3+H+zuRbnRhII0O5R5WaY=
X-Received: by 2002:adf:e011:0:10b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4abb2168f53mr62269664f8f.15.1796307006886;
        Thu, 03 Dec 2026 06:10:06 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm78089293f8f.23.2026.12.03.06.10.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:10:06 -0800 (PST)
Message-ID: <19ec489c-567a-4ab3-a611-b462eb7212bc@tuxon.dev>
Date: Thu, 3 Dec 2026 16:10:05 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for
 Renesas RZ/G3S
To: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com
Cc: cip-dev@lists.cip-project.org
References: <20261117114553.1484215-1-claudiu.beznea@tuxon.dev>
 <TY7PR01MB148181FCF588DAFADE5E80A90CD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <TY7PR01MB148181FCF588DAFADE5E80A90CD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 14:10:14 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25295
Content-Type: text/plain; charset="utf-8"; format="flowed"

Hi, Iwamatsu-san,

On 12/3/26 03:48, Nobuhiro Iwamatsu via cip-dev wrote:
> Hi Claudiu,
> 
>> -----Original Message-----
>> From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
>> Sent: Tuesday, November 17, 2026 8:45 PM
>> To: iwamatsu nobuhiro(岩松 信洋 □ＤＩＴＣ○ＣＰＴ)
>> <nobuhiro.iwamatsu.x90@mail.toshiba>; pavel@nabladev.com
>> Cc: claudiu.beznea@tuxon.dev; cip-dev@lists.cip-project.org
>> Subject: [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for Renesas
>> RZ/G3S
>>
>> From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
>>
>> Hi,
>>
>> Series backports the I3C support for the Renesas RZ/G3S. Along with it 2 client
>> drivers were backported, tmp108 and lm75, in a similar way it was done for
>> v6.1 [1] and v6.12 CIPs [2].
>>
>> Please provide your feedback.
>>
>> Thank you,
>> Claudiu
>>
>> [1]
>> https://lore.kernel.org/cip-dev/20260717131241.2233788-1-tommaso.merciai.
>> xr@bp.renesas.com/
>> [2]
>> https://lore.kernel.org/cip-dev/20260717131502.2234020-1-tommaso.merciai.
>> xr@bp.renesas.com/
>>
>>
>> Abdel Alkuor (2):
>>    hwmon: (lm75) Add AMS AS6200 temperature sensor
>>    hwmon: (lm75) Fix tmp112 default config
>>
>> Adrian Hunter (1):
>>    i3c: master: Add i3c_master_do_daa_ext() for post-hibernation address
>>      recovery
>>
>> Andrew Davis (1):
>>    hwmon: (lm75) Remove use of i2c_match_id()
>>
>> Arnd Bergmann (1):
>>    i3c: fix big-endian FIFO transfers
>>
>> Biju Das (2):
>>    pinctrl: renesas: rzg2l: Make QSPI register handling conditional
>>    arm64: dts: renesas: r9a08g045: Move max-frequency to SoC dtsi
>>
>> Claudiu Beznea (22):
>>    i3c: renesas: Check that the transfer is valid before accessing it
>>    i3c: renesas: Restore STDBR and EXTBR registers on resume
>>    i3c: renesas: Reconfigure the DATBAS register on re-attach
>>    i3c: renesas: Reset the controller on resume
>>    i3c: renesas: Perform Dynamic Address Assignment on resume
>>    i3c: renesas: Clean DATBAS register on detach
>>    i3c: renesas: Fix out-of-bounds access for newdevs mask
>>    i3c: renesas: Use reset_control_bulk_{assert, deassert}()
>>    i3c: renesas: Follow a unified pattern for transfer and command
>>      initialization
>>    i3c: renesas: Drop the explicit memset() call
>>    i3c: renesas: Update HW registers after SW computations are done
>>    i3c: renesas: Organize structures to avoid unnecessary padding
>>    i3c: renesas: Use the "dev_name:irq_name" format for the interrupt
>>      name
>>    i3c: renesas: Drop unnecessary tab
>>    i3c: renesas: Add runtime PM support
>>    i3c: renesas: Drop unused structure member 'resuming'
>>    pinctrl: renesas: rzg2l: Keep member documentation aligned
>>    pinctrl: renesas: rzg2l: Drop defines present in struct rzg2l_hwcfg
>>    pinctrl: renesas: rzg2l: Generalize power source code
>>    pinctrl: renesas: rzg2l: Unify power source handling
>>    pinctrl: renesas: rzg2l: Add RZ/G3S support for selecting I3C power
>>      source
>>    arm64: dts: renesas: rzg3s-smarc-som: Enable I3C
>>
>> Cristian Ciocaltea (1):
>>    clk: Provide devm_clk_bulk_get_all_enabled() helper
>>
>> Felix Gu (2):
>>    i3c: master: renesas: Fix memory leak in renesas_i3c_i3c_xfers()
>>    i3c: master: renesas: Use __free(kfree) for xfer cleanup in
>>      renesas_i3c_send_ccc_cmd()
>>
>> Frank Li (3):
>>    hwmon: (tmp108) Add NXP p3t1085 support
>>    hwmon: (tmp108) Add helper function tmp108_common_probe() to prepare
>>      I3C support
>>    hwmon: (tmp108) Add support for I3C device
> 
> Due to changes in the LTS, this patch cannot applied.
> Could you please rebase it and resubmit?

I tried re-applying this series, as is, on top of the latest linux-5.10.y-cip 
[1] branch but I see no failure. This is the git log I have after applying:

# git log --oneline
e2e70353a780 (HEAD) soc: renesas: rz-sysc: Convert to common field_get() helper
85950364db9a hwmon: (tmp108) Add basic regulator support
c0d7bc38c36e hwmon: (tmp108) Do not fail in I3C probe when I3C regmap is a module
dacf8920322d hwmon: (tmp108) Add support for I3C device
2d00eec23ec6 hwmon: (tmp108) Add helper function tmp108_common_probe() to 
prepare I3C support
edd12efad605 hwmon: (tmp108) Add NXP p3t1085 support
fe2bb0e9315f hwmon: (tmp108) Switch to DEFINE_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr()
dcef4a9dc60c hwmon: (lm75) Fix I3C transfer buffer pointer for incoming data
73fed304499d hwmon: (lm75) add I3C support for P3T1755
bfc69ff9dbd1 hwmon: (lm75) separate probe into common and I2C parts
599ce0e51f21 hwmon: (lm75) Remove superfluous 'client' member from private struct
273ee3674e4e hwmon: (lm75) simplify regulator handling
2f6a3397b87d hwmon: (lm75) simplify lm75_write_config()
c8f20bd3fe22 hwmon: (lm75) Hide register size differences in regmap access functions
b5724b9bdc90 hwmon: (lm75) Add NXP P3T1755 support
cd4dd4f96001 hwmon: (lm75) Remove use of i2c_match_id()
c3c5ba7159bc hwmon: (lm75) Fix tmp112 default config
1765fc32b981 hwmon: (lm75) Add AMS AS6200 temperature sensor
98cc917346bd hwmon: (lm75) remove now-unused include
cc975b5904f2 hwmon: (lm75) fix Wvoid-pointer-to-enum-cast warning
95b1cdef49d4 i3c: Handle drivers without probe or remove callback
5e0725b95d96 i3c: Correct the macro module_i3c_i2c_driver
035856062e51 regulator: Add devm helpers for get and enable
60e540ef96c3 arm64: dts: renesas: rzg3s-smarc-som: Enable I3C
6872d0cc0600 arm64: dts: renesas: r9a08g045: Move max-frequency to SoC dtsi
f8dc193beef1 arm64: dts: renesas: r9a08g045: Move interrupt-parent to root node
f1035efeda5e arm64: dts: renesas: r9a08g045: Add missing hypervisor virtual 
timer IRQ
292a28848f28 arm64: dts: renesas: r9a08g045: Add I3C node
bdbff75a5b61 clk: renesas: r9a08g045: Add I3C clocks and resets
1b16b0688795 pinctrl: renesas: rzg2l: Add RZ/G3S support for selecting I3C power 
source
993bdbd01e6f pinctrl: renesas: rzg2l: Unify power source handling
83eb7fff01a8 pinctrl: renesas: rzg2l: Generalize power source code
45f4e9266f2a pinctrl: renesas: rzg2l: Drop defines present in struct rzg2l_hwcfg
5b04d4f3a6f0 pinctrl: renesas: rzg2l: Make QSPI register handling conditional
a2d21091a740 pinctrl: renesas: rzg2l: Keep member documentation aligned
e3981d61a064 pinctrl: renesas: rzg2l: Fix type in .pin_config_group_get() callback
ebb75031d4c7 i3c: renesas: Don't register devices when ENTDAA times out
7617b4f958e7 i3c: renesas: Drop unused structure member 'resuming'
2fde1d13db20 i3c: renesas: Add runtime PM support
d4302491977a i3c: renesas: Drop unnecessary tab
b82eb969bfbf i3c: renesas: Use the "dev_name:irq_name" format for the interrupt name
6116003e2716 i3c: renesas: Organize structures to avoid unnecessary padding
473d883742f2 i3c: renesas: Update HW registers after SW computations are done
52d4ffb9b6c2 i3c: renesas: Drop the explicit memset() call
ca9467ec1791 i3c: renesas: Follow a unified pattern for transfer and command 
initialization
def4832f0e03 i3c: renesas: Use reset_control_bulk_{assert, deassert}()
ab9ec5c7ffc8 i3c: renesas: Fix out-of-bounds access for newdevs mask
a5773b2fdcd6 i3c: renesas: Clean DATBAS register on detach
42ba06af8546 i3c: renesas: Perform Dynamic Address Assignment on resume
48c8f49700af i3c: renesas: Reset the controller on resume
6d8d501cc92d i3c: renesas: Reconfigure the DATBAS register on re-attach
81c4b6eb9e5b i3c: renesas: Restore STDBR and EXTBR registers on resume
b48fc157f35d i3c: renesas: Check that the transfer is valid before accessing it
143ccd21cac5 i3c: master: renesas: Use __free(kfree) for xfer cleanup in 
renesas_i3c_send_ccc_cmd()
122ca8be092a i3c: master: renesas: Fix memory leak in renesas_i3c_i3c_xfers()
a6d5ea479d95 i3c: renesas: Add suspend/resume support
3243ff6319d6 i3c: renesas: Factor out hardware initialization to separate function
6179b0a069f8 i3c: renesas: Store clock rate and reset controls in struct renesas_i3c
42a4c833f7a9 i3c: renesas: Switch to clk_bulk API and store clocks in private data
6616b3138907 clk: Provide devm_clk_bulk_get_all_enabled() helper
e8ccf6f1aaf9 clk: Provide managed helper to get and enable bulk clocks
4b7c3cf8e19f i3c: renesas: Simplify return statement in 'renesas_i3c_daa'
df64c8470c2f i3c: master: Add basic driver for the Renesas I3C controller
022273c87c7b i3c: master: Add i3c_master_do_daa_ext() for post-hibernation 
address recovery
60bc9eeb0acb i3c: fix big-endian FIFO transfers
7eedcdbe6040 i3c: master: Add inline i3c_readl_fifo() and i3c_writel_fifo()
0a095d4d3e16 i3c: Add more parameters for controllers to the header
8d315d42fdcc i3c: Standardize defines for specification parameters
c976c5b8b2b3 bitops: add generic parity calculation for u8
a45742801e03 (linux-cip/linux-5.10.y-cip) arm64: dts: renesas: r9a07g044: Add 
DMA properties to serial nodes
8f298c474af3 dmaengine: sh: rz-dmac: Set the Link End (LE) bit on the last 
descriptor
e00ba049eb90 ASoC: renesas: rz-ssi: Use generic PCM dmaengine APIs
3543b25b586d ASoC: renesas: rz-ssi: Add pause support
eeaf9d2b6331 ASoC: renesas: rz-ssi: Fix playback and capture
ef2c96c0fb84 ASoC: renesas: rz-ssi: Drop goto label
b8842572e5b6 ASoC: renesas: rz-ssi: Drop the & operator in front of function name
57eb399992e6 ASoC: renesas: rz-ssi: Drop unnecessary if condition
ad341b2bded5 ASoC: renesas: rz-ssi: Simplify the logic in rz_ssi_stream_is_play()
cb9fd25f3c82 ASoC: renesas: rz-ssi: Use guard() for spin locks
3f756323be97 ASoC: renesas: rz-ssi: Add a check for negative sample_space
f27bd8fd57e3 dmaengine: sh: rz-dmac: Fix off-by-one in residue lmdesc lookup
bdd73866557d dmaengine: sh: rz-dmac: Add suspend to RAM support
24b511190cc4 dmaengine: sh: rz-dmac: Add runtime PM support
5664ef7000a2 dmaengine: sh: rz-dmac: Adjust rz_dmac_chan_get_residue() to return 
error codes
c7a3b8121546 dmaengine: sh: rz-dmac: Add cyclic DMA support
9537afac5376 dmaengine: sh: rz-dmac: Drop the update of channel->chctrl with 
CHCTRL_SETEN
a1eef2c93f17 dmaengine: sh: rz-dmac: Refactor pause/resume code
fd304abdcd61 dmaengine: sh: rz-dmac: Use virt-dma APIs for channel descriptor 
processing
d802a89e51d3 dmaengine: sh: rz-dmac: Add helper to check if the channel is paused
8f3837f7fa6f dmaengine: sh: rz-dmac: Add helper to check if the channel is enabled
87d82945a6c7 dmaengine: sh: rz-dmac: Save the start LM descriptor
8f94bcc2d3a1 dmaengine: sh: rz-dmac: Add helper to compute the lmdesc address
605940f44a8a dmaengine: sh: rz-dmac: Use rz_dmac_disable_hw()
a92518a315ce dmaengine: sh: rz-dmac: Use list_first_entry_or_null()
957e55b9253c dmaengine: sh: rz-dmac: Fix incorrect NULL check for list_first_entry()
b75fd093de44 dmaengine: sh: rz-dmac: Move interrupt request after everything is 
set up
beee7bd6d523 dmaengine: sh: rz-dmac: Add device_{pause,resume}() callbacks
82a77dec1ea6 dmaengine: sh: rz-dmac: Add device_tx_status() callback
4187ea958ebb dmaengine: sh: rz-dmac: Use rz_lmdesc_setup() to invalidate descriptors
9effd70d8442 dmaengine: sh: rz-dmac: Drop unnecessary local_irq_save() call
fc25939124b9 dmaengine: sh: rz-dmac: Drop goto instruction and label
7006036e105b dmaengine: sh: rz-dmac: Drop read of CHCTRL register
436a9ad99ed7 dmaengine: sh: rz-dmac: Move CHCTRL updates under spinlock
342e3be23516 dmaengine: sh: rz-dmac: Protect the driver specific lists
8353d6ebfd83 dmaengine: sh: rz-dmac: Make channel irq local
ca79eed1cd85 dmaengine: sh: rz-dmac: handle configs where one address is zero
b19f3d552354 dmaengine: sh: rz-dmac: Avoid format-overflow warning
bd8b111cdf1d (tag: v5.10.275-cip80) Mark this as 5.10.275-cip80 release.

> Commit: cc97bfac5a53 ("hwmon: (tmp108) Fix initial conversion delay and wait until ready")

This commit is also present on my tree:

# git log --oneline drivers/hwmon/tmp108.c
85950364db9a hwmon: (tmp108) Add basic regulator support
c0d7bc38c36e hwmon: (tmp108) Do not fail in I3C probe when I3C regmap is a module
dacf8920322d hwmon: (tmp108) Add support for I3C device
2d00eec23ec6 hwmon: (tmp108) Add helper function tmp108_common_probe() to 
prepare I3C support
edd12efad605 hwmon: (tmp108) Add NXP p3t1085 support
fe2bb0e9315f hwmon: (tmp108) Switch to DEFINE_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr()
cc97bfac5a53 hwmon: (tmp108) Fix initial conversion delay and wait until ready
dfce0c917cd5 hwmon: (tmp108) Fix jiffies wraparound in conversion-ready check
6748703856d4 hwmon: use simple i2c probe function
c942fddf8793 treewide: Replace GPLv2 boilerplate/reference with SPDX - rule 157
6cbd4926a2ac hwmon: (tmp108) Use HWMON_CHANNEL_INFO macro
1c96a2f67cd9 regmap: split up regmap_config.use_single_rw
66e1c9171339 hwmon: Add Texas Instruments TMP108 temperature sensor driver.

Please let me know if I'm missing something.

Thank you for your review,
Claudiu

[1] 
https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/log/?h=linux-5.10.y-cip
