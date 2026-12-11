Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970200;
	b=Flx7E2WGbQwo2Hsfc7mkBdzDWBwZnF4GDXwKklGRMmDMNJwdkMR8H2AJ7d92q/lv+hWk
	 4RduUCB+IP2QIcDciFsDYxaTlItxoa+AJURgLlpUUoog1nc6pLzfrLyTV45MyH5avbePJ
	 hVnOEOMijZoTi0Y4lpPP+rNmRdcuy+qwC3xfqm70skl0TJNgIWx3qWA5wXJZf0Ulavx8j
	 lJvGvHJEBXynQ8ccek+t2fJiCYY95HkCehU4GmplrU7B1OMI4nH5opI1PstYOEO8P2PCv
	 TQ95tFE35OJWcYxhPDpQgxSJ1mK2dA+xGXm83RoR3x0E/8ZTfwbSnqm+rAHrf2GNKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8fOLW5YCGWNLz2HQNjLQNkJ4quXf4TK80zoigiXnQU4=;
	b=KCGfZB/uRKp+NVt3gVg33je2x9+8WrYfLY4SEVvwQozdVb7Y2ier8PJtchozC98f/hfV
	 Gn6uoXOEh4G5akLwoeW2D+eGEEV/h1rG+65Yskxw8b9fsvWMtZld0+HSzU1MtAguGkQHx
	 ByO4BeUQ+JZkFLGpIPv/TUcjXcL8ZPtBRIpndT+Dl5s3s6etVVs+RNXXNuG6zAeuedLzf
	 /cOS2UbWO0lNhGgrS1m/iPLk20fiy2HE3Oi1sTDV3u6Hb6ddOKH2Id7b+pK/nI+hl4bd0
	 I+DA//xqPNYBz5f6WnJxLOy/Wr9SaMofLaTfLz2H2PdDfk+miFad8EZxi/k5erZlrqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7P1v0AC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25398606A697
	for <nova-gpu@lists.linux.dev>; Fri, 11 Dec 2026 06:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7P1v0AC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7611F0093B;
	Fri, 11 Dec 2026 06:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970199;
	bh=8fOLW5YCGWNLz2HQNjLQNkJ4quXf4TK80zoigiXnQU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D7P1v0ACfheI+d7biNL+sV9nqGVNrq1BSIMfFXOisfuI3ztTBAPi5eJOhPt52f9Dx
	 NSOuvvwYcb8a7y+kFJLOUpj0vXByFlFTzfhir2Q2w/9Oq7Ady2glRU5UPpKMoYnitN
	 YWzRkBn/FsBxoH1YU/HrwKLcLMonHzcm8QQZMDcJj6StM8tjO/Pp+fuIaBBXETClY4
	 QDbyd4Od21d0nGGIQplAjxAY2NvdEmoAQL1CVe1zfMwfY3wss0CnmuUC/Lz1Z5DmkR
	 SmjNfs/LJTsqWYHyOze2pex6fmJ+sRKS391N4UvSCgvIBvMB84F0P9QrsrYK649ld6
	 101pQgaPXwURQ==
Message-ID: <sashiko-outbox-262669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/17] gpu: nova-core: gsp: delete the r570 RPC
 commands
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
In-Reply-To: <20261211-b4-r000-switch-v2-16-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-16-0b869dcbefec@nvidia.com>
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
Date: Fri, 11 Dec 2026 06:23:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gpu: nova-core: unclosed impl block in sbuffer.rs breaks
  compilation
--

commit f1b4238d239f387c13b682f1b17e7d105884f0ad
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: delete the r570 RPC commands

This commit deletes the unused r570 RPC commands module and its firmware
payload wrappers after the switch to the r000 GSP firmware.

> Delete the unused r570 RPC commands module and its firmware payload
> wrappers.

[Severity: High]
Does nova-core still build at this commit?

In drivers/gpu/nova-core/sbuffer.rs, the closing brace for the
impl<'a, I> SBufferIter<I> block containing SBufferIter::read_exact() is
missing:

drivers/gpu/nova-core/sbuffer.rs:SBufferIter::read_exact():
    ...
        Ok(())
    }

impl<'a, I> SBufferIter<I>
where
    I: Iterator<Item =3D &'a [u8]> + Clone,

This leaves the impl block unclosed and breaks compilation of nova-core.
The brace was removed earlier in this series in commit "gpu: nova-core:
gsp: delete the GSP sequencer" when deleting flush_into_kvec(), and it is
not restored in the rest of the series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-r000-sw=
itch-v2-0-0b869dcbefec@nvidia.com?part=3D16
