Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824341;
	b=TcRx5uCwlpe861amc+HOWP3Ws/2mmkHfP+UkUjiR+4R0Vjl/PGDZlFHeJfKofva4XgV3
	 pD1pHOQjGQkes6KdWZqV1TCDc5hndZCVUIz0hC3gg8RTqueoHTOpuM2669evY84FRRvMB
	 fXMEUAk5WOa2eSkCZZp4fuieqHhVSBwUkYjCwlRbpowGK88bS6IpgjSUkm05JcrESjZJl
	 PnbL4UsadWjeiLuiUbPu64GHWPKdDHwiA+f4oLibwFGdoWUbgwiNRKOSlD+fXM4orMqWT
	 gMAPEakufwUj4JxAE0Y2x6vJ+w+t0lidUlOEKGC0AsLkMvfELKugklE7c7oLtgtKDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jFp0AiXHMqqvR0HsBQWBixilJoNelr0csQDK/28tg9Q=;
	b=E+e96QqFzc/HibCafJbinnZVEhRBfrRczssqhc7WrbL43ES9iKC6gIdK7PNJbBKZhuHv
	 HUHRGxZFvH9/VHb07t7oUhoV3jufD5l2kVNDyKHqEP4eCZRzQZAY740jzXWeb1reS0yk1
	 83HJsWJ+6m443YUtNCqW0W0ZSEppbjYageTDinNDPmgIoTSjmyp3nT52J1Bye+byZEe99
	 MRkcJn67ZwQUbSbhT5ospI/QfXJyml0291koaXalKMjdvFJABRcE/ADXjyq8dgt7DlLmU
	 Wcw2ZxMzXaFD6NPO7Jmz61zisDEGsjhg4fyqulaAw5B7nIT6GUZBsaBhhegZxLM4+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXsOFsb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C56C606A31A
	for <nova-gpu@lists.linux.dev>; Mon, 21 Dec 2026 03:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXsOFsb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC5B1F000D9;
	Mon, 21 Dec 2026 03:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797824340;
	bh=jFp0AiXHMqqvR0HsBQWBixilJoNelr0csQDK/28tg9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gXsOFsb02ZsAjqkeXRG8QzU+OD/ubN/GgnGSdHBxOKKiJDNCpggTxmFBfWbks4XL3
	 RS/TXy4izJ1/80fqcFkkg4lezEgmGB6lPInEC9s+SkqJ0Ot21DFVCJeMpsrrnZ+aFx
	 02bEB/OmU3+Ab8Htm+3glz323FG+xDtsyRXukIEpd7bhpTrzYzRGkT1H+KguHlg76R
	 gpGe++ZnQmPrVyq1M9gQm+7YRZfPVxuDUVGNoIKEspOunsu61jDnltRh3tORsbePZy
	 KtbbAEzLcu9N36zmWW9CfUebmY61b0csEQp6J3GYLGW9an22t7JPStyM41mlMtdsNP
	 FrzW7aebNTbrQ==
Message-ID: <sashiko-outbox-280912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/8] gpu: nova-core: gsp: derive zerocopy's
 `most_traits` on bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Abdiel
 Janulgue" <abdiel.janulgue@gmail.com>, "Robin Murphy" <robin.murphy@arm.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev
In-Reply-To: <20261221-b4-dma-zerocopy-v1-4-9d65b236783c@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
 <20261221-b4-dma-zerocopy-v1-4-9d65b236783c@nvidia.com>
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
Date: Mon, 21 Dec 2026 03:38:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: rust-analyzer breaks on bindings.rs unions with
  most_traits
--

commit cf5923d7a6b9d942dd36402b58f2df248d15564c
Author: Alexandre Courbot <acourbot@nvidia.com>

gpu: nova-core: gsp: derive zerocopy's `most_traits` on bindings

This commit adds zerocopy_derive::most_traits to the generated r000 GSP
firmware bindings in drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs.

Link: https://github.com/Rust-for-Linux/linux/issues/1241

> diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/g=
pu/nova-core/gsp/fw/r000_00/bindings.rs
> index a40b9faf5ae97..74971f344dcf7 100644
> --- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs

[ ... ]

>  #[repr(C)]
> -#[derive(Copy, Clone, MaybeZeroable)]
> +#[derive(Copy, Clone, MaybeZeroable, zerocopy_derive :: most_traits)]
>  pub union rpc_message_rpc_union_field_v03_00 {
>      pub spare: u32_,
>      pub cpuRmGfid: u32_,

[Severity: Low]
Does deriving zerocopy_derive::most_traits on the four C unions in
bindings.rs break make rust-analyzer?

Because rust/Makefile builds zerocopy_derive without
zerocopy_derive_union_into_bytes, derive_into_bytes_union() emits a
#[cfg(not(zerocopy_derive_union_into_bytes))] compile_error! in its Ok(...)
output, which most_traits cannot suppress via skip_on_error().

Kbuild passes --cfg zerocopy_derive_union_into_bytes via
RUSTFLAGS_nova-core/nova_core.o in drivers/gpu/Makefile, but
scripts/generate_rust_analyzer.py only uses include/generated/rustc_cfg for
driver crates, so rust-analyzer hits compile_error! on all four unions.

Propagating zerocopy_derive_union_into_bytes to nova_core in
scripts/generate_rust_analyzer.py (or enabling it in zerocopy_derive-cfgs in
rust/Makefile) would avoid breaking rust-analyzer on nova_core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-dma-zer=
ocopy-v1-0-9d65b236783c@nvidia.com?part=3D4
