Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5534.1796381122634586439
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 02:45:22 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: srs0=valf=jx=tuxon.dev=claudiu.beznea@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D6CF62DB2;
	Fri,  4 Dec 2026 10:45:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F4B1F00A16;
	Fri,  4 Dec 2026 10:45:20 +0000 (UTC)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
To: nobuhiro.iwamatsu.x90@mail.toshiba,
	pavel@nabladev.com
Cc: cip-dev@lists.cip-project.org
Subject: [PATCH v2 5.10.y-cip 0/3] hwmon: (tmp108): Add I3C support
Date: Fri,  4 Dec 2026 12:45:15 +0200
Message-ID: <20261204104518.1192293-1-claudiu.beznea@tuxon.dev>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 10:45:28 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25302
Content-Type: text/plain; charset="utf-8"

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

Patches in this series add I3C support for the tmp108 driver. The
initial version was posted at [1]. The patches in this version are
rebased on top of the latest v5.10 CIP as requested in [1].

Thank you,
Claudiu

Changes in v2:
- rebased on top of the latest v5.10 CIP

[1] https://lore.kernel.org/all/20261117114553.1484215-1-claudiu.beznea@t=
uxon.dev

Frank Li (1):
  hwmon: (tmp108) Add support for I3C device

Jarkko Nikula (1):
  hwmon: (tmp108) Do not fail in I3C probe when I3C regmap is a module

Stanislav Jakubek (1):
  hwmon: (tmp108) Add basic regulator support

 drivers/hwmon/Kconfig  |  1 +
 drivers/hwmon/tmp108.c | 35 ++++++++++++++++++++++++++++++++++-
 2 files changed, 35 insertions(+), 1 deletion(-)

--=20
2.43.0

