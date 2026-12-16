Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388649;
	b=lJGInfSpxkQhl81oN2fCDSXm+dLX0sT53tVFZ80MKKooDmU1Ewvw1iOgkR3aJjNT9Tzb
	 UcwviCiAEN8ujB1I93HNo8yIWLzihXGUFb/GAcEuSm4ziuMXxr4AJnXPI8fia/RUNGfWR
	 3MeqZf59P37FeybRKzEJmjZVQewdfGzVD75CFJVZEpaQujoPLdcpbnIm7aVhoyYmiDYbI
	 rTE6mGyt7WVmTMISqmYt7nfVmkDPiVHhNGoJ5r9KRxIlWYxovcfl7RBamkorkUmLOIijU
	 sb34jHCnoR6thdqT6DSWpXmPrsTQXhGb7IVEu2gtHBDIbvcuhqV5aFvR8IhAXh+eWEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3R+PvHVjWEYhATqWvZdldooxOK7/DE/ftBTtDmS0oWg=;
	b=BBYymwWap9AI8nQ0rVMvD1p1x8aznekVTg33I5b9abe3dcR+OHiCd1YDLFycWhrff9Zf
	 f/GS7GPxNzkmk47cO3L6ijyAxuilmt774zR5hc+Po9gurC2YgmDHUe/YTUiDHdXSGxHL2
	 aEC5jDSk4y7ayMfsP1Z2T3FIoeHBsm3TAMPQtuYY+zZGBoEtl8fDuC4JWusEe/j3PXx6y
	 3EzoGysQ+0YkuwcTI2PdAehKvtAVCVNnkvvfJipVkQqCvvARBGdRnrfhpQISF1mu5DRpY
	 dL1enyHFZKQjvv9xyiIfbmx9SVW+foK8ShQR7umMv+lNU8sJZuRe36yKMWjo4/qDDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lojxn2Rj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB48606A32D
	for <nova-gpu@lists.linux.dev>; Wed, 16 Dec 2026 02:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lojxn2Rj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1D01F00936;
	Wed, 16 Dec 2026 02:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388649;
	bh=3R+PvHVjWEYhATqWvZdldooxOK7/DE/ftBTtDmS0oWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lojxn2Rj7t8eGR/A57CtfL3MzkrBtBB393fJ+BW93cupBfYiqcEEojJqvhCwBgrTN
	 V8UgtToutNEvMpZttc9wAfR3cBE+2PKPWZVPed1fqAobR4Bw0F9WJFeXkGTs7GMZCa
	 Ae1gJBYf5qMrjSmdCPQzvTMNubaCzdC+HBj1WAQtT/N6jNxo5jwYCmCXFfTEXw4ZbP
	 Dlg60LQImu0t84euzRzd8r4vhPDgmgP6zmP5kPlgXekAEeMHR47/q4g+mixGzb7j+1
	 mMTB5KqZcJk7lgaNNSMdm6thruCbDN6Z48qsE/bd1dhqr9q/e9Tz/7WoTiTtA8HBH6
	 K2odOqKudpRYw==
Message-ID: <sashiko-outbox-271889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/18] gpu: nova-core: gsp: populate VF information
 in GSP_INIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-r000-switch-v3-5-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
 <20261216-b4-r000-switch-v3-5-613f7bf5ec08@nvidia.com>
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
Date: Wed, 16 Dec 2026 02:37:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: GspInit::new() doc omits ENODEV and EINVAL
  errors
--

commit e6a92217d69d04d4d37ce90a7560b5a01bf90cc4
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: gsp: populate VF information in GSP_INIT

This commit populates the NVKV VF information and RMSetSriovMode registry
key in GSP_INIT when vGPU mode is enabled, reading the VF topology from
the PCI SR-IOV extended capability.

> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> index b0058398b3d0e..a2aeadeb9fc91 100644
> --- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs

[ ... ]

> @@ -57,9 +58,11 @@ pub(crate) fn new(
>          pdev: &pci::Device<device::Bound>,
>          chipset: Chipset,
>          sys_timer_offset_ns: u64,
> +        vgpu_state: VgpuState,
>      ) -> Result<Self> {
>          let mut encoder =3D Encoder::new();
> -        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(=
&mut encoder)?;
> +        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns, vgpu_sta=
te)?
> +            .encode(&mut encoder)?;

[Severity: Low]
Should the Errors doc comment on GspInit::new() also list ENODEV and
EINVAL?

GspInit::new() propagates errors directly from GspInitRequest::new(),
which now documents ENODEV and EINVAL when vGPU is enabled (as well as
EINVAL for PCI BAR queries), while GspInit::new()'s doc comment still
lists only ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-r000-sw=
itch-v3-0-613f7bf5ec08@nvidia.com?part=3D5
