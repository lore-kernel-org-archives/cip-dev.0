Subject: Re: [PATCH v2] initramfs-crypt-hook: emit TPM DA lockout metric
To: cip-dev@lists.cip-project.org
From: "Sercan Sari" <sari.sercan@siemens.com>
X-Originating-Location: Vienna, AT (136.226.198.245)
X-Originating-Platform: Windows Edge 159
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 23:37:14 -0800
References: <20260930140029.3767397-1-sari.sercan@siemens.com> <6f96fe02-dd1f-4b5f-b46f-ab2f8375bf94@siemens.com>
In-Reply-To: <6f96fe02-dd1f-4b5f-b46f-ab2f8375bf94@siemens.com>
Message-ID: <769878.1798011434414616383@lists.cip-project.org>
Content-Type: multipart/alternative; boundary="tZXzvz1ZUtN4TiIFEw6K"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 07:37:22 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25484

--tZXzvz1ZUtN4TiIFEw6K
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 01:22 AM, Jan Kiszka wrote:

>=20
> You should bump the recipe version as well.

v3 has been sent with bumping the recipe version.

>=20
> Unrolling this line would make the code more readable.
> tpm2_report_da_metric currently suggests to unconditionally run
> completely.

case statements are unrolled in the new version.

>=20
> Note that this will probably need porting to
> https://gitlab.com/cip-playground/embedded-dracut-modules as well,
> latest when support for it is merged into isar-cip-core.

It'd better to address this part in a separate patch.

--tZXzvz1ZUtN4TiIFEw6K
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Wed, Dec 23, 2026 at 01:22 AM, Jan Kiszka wrote:</div>
<div>
<blockquote>You should bump the recipe version as well.</blockquote>
v3 has been sent with bumping the recipe version.<br />
<blockquote>Unrolling this line would make the code more readable.<br />tpm=
2_report_da_metric currently suggests to unconditionally run completely.</b=
lockquote>
case statements are unrolled in the new version.<br />
<blockquote>Note that this will probably need porting to<br /><a href=3D"ht=
tps://gitlab.com/cip-playground/embedded-dracut-modules" target=3D"_blank" =
rel=3D"noopener">https://gitlab.com/cip-playground/embedded-dracut-modules<=
/a> as well,<br />latest when support for it is merged into isar-cip-core.<=
/blockquote>
It'd better to address this part in a separate patch.</div>

--tZXzvz1ZUtN4TiIFEw6K--
