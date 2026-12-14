Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291261;
	b=VrQIObQCsyc/oXE+untjILh4tCA1DCJcvLergnEVx2lJGdFvelgWOxQsmXy5byH90sXn
	 S/JyuTEys90PuTm3jHOUhwcG3S8mPZPQhd2bW+Ln5ZXHefKE4GXi1Jdt/005mA/wJzYgx
	 rCIx3s76rFsXr3RdjkO2Wbvia8MvWLgDgjt2kAoSgc28mGjSX6pZncSeWypKU88giucaf
	 Jx8sIHgn9YklRmEsoFmLnYH1mWzeubrX18MlVGiGuPfdzZqqb0JdPCpi3zLCScQjk8M9D
	 UkajJqomL2hOJ260Dem8mJuMiKAsNeMeNZSBFdmVfcKr6e1IccPZ3XALIs0NjqpxUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mHiCUNc1Bh2V5olhA1X5gbt8B6t3BzoTzD2x6pQqubc=;
	b=z2MX/3kG3lAeUpNbZ+6Rbk++CDIprJ0ecK085l1L8Cd6y97Z+NrBrRfOUeuJd4zWbOyl
	 AA1VBh+HGmtQeh67udaELIuKoUC1qWaEBzdqiSbSybNxsEdEdQiA7TQJ5S4IRD12iJEI4
	 ZcDNeqLI57n+0Rm8DPNTHvctrVh8Hn90dxzeyAVI7cKz+Q2rQ0iT7iwIUO3qNEMzB4Qdh
	 Ip/j7vbXfstZdfyyNZEm/98rDUzdceBsKE8RVdKXA1tYba/uYCE2d7rJSy/VG0/HCRORt
	 iJN6IAZHZYi3a8mH2D8C4Sp8f4NSo/KqVcG9NnAWfM4MlriRCUQuatkQ0ASRZpTUUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BY66MHAi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56D4606A31F
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BY66MHAi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85BF71F00936;
	Mon, 14 Dec 2026 23:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291260;
	bh=mHiCUNc1Bh2V5olhA1X5gbt8B6t3BzoTzD2x6pQqubc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BY66MHAiPvKbZ73d7ArDkuZnvlfToet25FbFaJuQQuOqku75XIzAr5MbRn+ymVIN5
	 p6tttJjLZUt0qFxf/IxwhjdJpS7HPcuYmeUWdx1jGylXWK95g2QafxOXSg7KjG0GLN
	 /tbr80DeSAa/08HXOP+HaY9ucpY7Fnv1wn3sn5yb8VFuBEEzyjoZ/oEduFHeb1RuIu
	 0oE+FH4EC272EqNpGjBrdwfO6xKoq4gIuHQPZ47yI5X2nzKvaihG5mxbTSj9RvsSyt
	 fHSOxObGZIUtAOK8zKa69REOYANSz8L5HnxY6RVNo/2gY6r/BgDg3M13uK2rrJY8cF
	 HIxFbU5zOWFuw==
Message-ID: <sashiko-outbox-269616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/4] rust: miscdevice: add support for indexed
 device names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timur Tabi" <ttabi@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, jhubbard@nvidia.com, ecourtney@nvidia.com, nova-gpu@lists.linux.dev
In-Reply-To: <20261214232400.2459837-2-ttabi@nvidia.com>
References: <20261214232400.2459837-1-ttabi@nvidia.com>
 <20261214232400.2459837-2-ttabi@nvidia.com>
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
Date: Mon, 14 Dec 2026 23:34:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: miscdevice: missing #[inline] on MiscDeviceOptions
  constructors
--

commit 91e093ee0a369df4bb812c53b9d245ae767c1209
Author: Timur Tabi <ttabi@nvidia.com>

rust: miscdevice: add support for indexed device names

This commit changes MiscDeviceOptions to store an owned CString name
and adds MiscDeviceOptions::new() and MiscDeviceOptions::new_indexed()
constructors, updating MiscDeviceRegistration and the miscdevice sample
accordingly.

> diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
> index 3a672f4ac914d..d81717d940409 100644
> --- a/rust/kernel/miscdevice.rs
> +++ b/rust/kernel/miscdevice.rs

[ ... ]

> @@ -36,18 +37,38 @@
>  };
> =20
>  /// Options for creating a misc device.
> -#[derive(Copy, Clone)]
>  pub struct MiscDeviceOptions {
> -    /// The name of the miscdevice.
> -    pub name: &'static CStr,
> +    /// The name of the device node in `/dev`.
> +    name: CString,
>  }
> =20
>  impl MiscDeviceOptions {
> +    /// Create a misc device whose device node is called `name`.
> +    pub fn new(name: &CStr) -> Result<Self> {
> +        Ok(Self {
> +            name: name.to_cstring()?,
> +        })
> +    }
> +
> +    /// Create a misc device whose device node is called `name` with
> +    /// `index` appended to it.
> +    ///
> +    /// This is for drivers that give every device they probe a device n=
ode of
> +    /// its own.
> +    pub fn new_indexed(name: &CStr, index: u32) -> Result<Self> {
> +        Ok(Self {
> +            name: CString::try_from_fmt(fmt!("{name}{index}"))?,
> +        })
> +    }

[Severity: Low]
Should MiscDeviceOptions::new() and MiscDeviceOptions::new_indexed() be
marked #[inline]?  Both are small single-expression wrappers in the
kernel crate, and without #[inline] callers in separate driver crates
cannot inline them without link-time optimization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214232400.2459=
837-1-ttabi@nvidia.com?part=3D1
