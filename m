Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468495;
	b=x2iCVTcmuKQTyrSHmpAQgWnlWLtUbH9Iy02GY741YLhZELtgknrXYF1pF9cW64bfm6jj
	 KhpLPyLY7IQNuODiw4cyfXiRmwcMw3K/NihqfQjhAetqC7TEZhiKvDkTg7NJjhzC2fCxO
	 ZrbbxBBZZnWch9cstaAC5a2tGWFcXnsRoh47e/q2XO0vSBzxzqfO2lYxYaM16+g4DKO+w
	 0To15cEtgIFZnJDZp6AWEaFHx2WCqp3kw/SmQHOx7bYxu+8ca73kni9gWzNKr3tbSmpkL
	 B21H8/b1GvvOK9Ap3dkR8koshOnUi812A+V75b3JI3AzCuu9hlTfJx+Ih8hizhe4O5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zvM+BVk8FN04AGHVb49tIo32sTXGezuYJVpUYZw75EI=;
	b=CI4GfMzOimc/mqp7pRa102eCVcuEr78Xk6kVyga+yA24KUCWVP9VvT9Rw26I0fbfj1dE
	 2rfMMnAkjI76ZFNcvHSBKtj9XoDtK7BEmwEvfqxYbanC+9b8saHYJQzfQ6YexIGuU66lY
	 JO1xPe3GaNuuHNmG1pgS/QcT+zr61OG/9L+aMe+hxQItOZneNVQkqKFGJWTdGcbomHDhk
	 ZZLEcL+WGkdutRFcoyyB9Z6Etr3IUwIxVwcRoC/5Q0vmuDS8r0fsy4w2j7Xx2vm/UiSrM
	 4ULD1o/RKyXHeBuO+XDGNQgq94QSbSij5uWdAmdNX4eOdsU7wwi1wtrJ0Q0EnLxrj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8ZzsPVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504D2606A683
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 14:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8ZzsPVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633F01F000DB;
	Mon, 28 Dec 2026 14:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468494;
	bh=zvM+BVk8FN04AGHVb49tIo32sTXGezuYJVpUYZw75EI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8ZzsPVU2JwnCIn6wWTraccxyf60snN4mL56OOrIRy3twKMYtwzHsdzteWWktq8+J
	 X+JRD9xYhwKlHKozgq5xK70Wk7ojHJm+7XyVJTXIAVBucRQeqhFD4dQDHCbgWhwH/A
	 EpLKrGXBWUdkve5oL97X6LMtmckHqwcL8oWijqAIiEtOhumvcroaCavyal2D/yKMLd
	 WU39FDKyXstWUT7yuBt//xEleb6reQA5HOG3o6OAYrFvKsD8ZGI4KibKmKMXCp08XV
	 SdC6o+55hOpiE3O/yZU7Y3O1Z5NLbgJEvvaV7/KR1Mh+1xi74XLWh1eHHsfgdcB4Zd
	 yPmAdRwhP5Q8Q==
Message-ID: <sashiko-outbox-290537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boost clocks when booting
 GSP-RM on FSP architectures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-gb-clk-boost-v1-5-d420211c3024@nvidia.com>
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
 <20261228-gb-clk-boost-v1-5-d420211c3024@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:34:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nova-core: Gh100::boot() arms unload_guard before enabling
  FSP clock boost
--

commit 4567cda3cee17ea32e20f58f8a1b4030d2eb25db
Author: Alexandre Courbot <acourbot@nvidia.com>

gpu: nova-core: gsp: boost clocks when booting GSP-RM on FSP architectures

This commit queries FSP for clock boost support, advertises it in GSP_INIT,
enables clock boost before booting GSP-FMC on Hopper/Blackwell, and
disables it during unload.

> diff --git a/drivers/gpu/nova-core/gsp/hal/gh100.rs b/drivers/gpu/nova-co=
re/gsp/hal/gh100.rs
> index ef908649b3fd9..df7ac8efedcfa 100644
> --- a/drivers/gpu/nova-core/gsp/hal/gh100.rs
> +++ b/drivers/gpu/nova-core/gsp/hal/gh100.rs

[ ... ]

> @@ -172,6 +184,7 @@ fn boot<'gpu>(
> =20
>          let fsp =3D unload_guard.1.fsp.as_mut().ok_or(ENODEV)?;
> =20
> +        fsp.send_clock_boost(dev, ClockBoostState::Enabled)?;
>          fsp.boot_fmc(dev, &fb_sizes, &args)?;

[Severity: Medium]
Should unload_guard be armed after send_clock_boost(Enabled) succeeds?

Because unload_guard is already active here, an error from
send_clock_boost() drops the guard and runs FspUnloadBundle::run() even
though clock boost was never enabled and boot_fmc() was never called.

FspUnloadBundle::run() then polls for GSP halt and sends an unpaired
ClockBoostState::Disabled command, since send_clock_boost() only checks
clock_boost_supported().  After a timeout in Falcon::recv_msg(), that
overwrites FSP EMEM at offset 0 and adds another 2-second stall.

Extracting ctx.fsp and enabling clock boost before constructing
unload_guard would avoid running the unload path on this failure while
keeping the same drop order relative to args.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-gb-clk-boo=
st-v1-0-d420211c3024@nvidia.com?part=3D5
