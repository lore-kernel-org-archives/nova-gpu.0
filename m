Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824212;
	b=HOmEbV64w8mkd7tRUoAVPcgT38ZeY0XfFT/4vSOBK7BieWUCy3LhFRSvQXiz5PaMKsYc
	 ci0qjnm+ft3cNskJ4hAXQRexJoIOVRW6VsG2Ch+g7vwho/wbyGNWV09qX5agfQuyfTxR0
	 wDixLBJt1vB5qOYV1n8seJta055TNDDHNpRsfnh2fd7xBCVxxhf2SVtjdUs/utTOAlWB8
	 HN7weQJXoarj8426EHCONBJyNd7cSbgf1TNNiLrf1P56R71tTc+uhlagwD8iK1MY/ae3A
	 U8gFLakpS3LmvAlUIB2VvX1pG6Wi1l6fNmSb4L8sq7w6++X3RmbKs0T1RvD69ckhgcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ev/zxgg7xXvVcIuGWneXiwlIa8Mc9SUC8TupHWGnB8Q=;
	b=tDbwl7cVnTWWzqz5+XkYx7iMTKNlcCyOxBi0NSwGKT6w6B3bj5IhMesuJ1xtCcw6WaD1
	 5HbwaRaGHc1oewrRYavxMhUu9SFLV1LYZ6T09CrkQEnCxVFsnd9pgHTjBmBhFo1zI+AJY
	 Cz+0n3r8FWiUsEAnKNlBKa2wzqkwgMZkfoYjxwWGnNeXE31VrVm07G9Fv4aAaNmjfutTO
	 Bn95c/fxHbsy2AYjjsHw52jJK6oLr2mOXAu6U9N3oMkxFZMFuBtZ7/wV5Q6zcrR8dRgQy
	 sXcDLW2vgXVPvnkNRt+LbY3aBDecuK7ubGSho/xXhMDP1h48Kik4yeZgK8WFExPSPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdnfvh9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401F6606A31A
	for <nova-gpu@lists.linux.dev>; Mon, 21 Dec 2026 03:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdnfvh9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E401F000D9;
	Mon, 21 Dec 2026 03:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797824211;
	bh=Ev/zxgg7xXvVcIuGWneXiwlIa8Mc9SUC8TupHWGnB8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdnfvh9npFNDf1/bbvA8Inkpwb9Wl6B1ycgo27/k9mtpbGLLX9gUmjvCaks3xDc8i
	 REoV9NLf8t6xK6B6s7T5M9KKTnaa3I8n2ZM9hfbWNC9orkfVlzyqQ9EQHDYVkYp9y4
	 EJNFjTq+1/gnd/alHZea4kgR1Upn2ASlPt0uStRelZqZ1AeAR0ORKbCSUjK2v8U5/j
	 xe9saADtEGSuLhi8uR81EYqjphardYugGO2kkk3iXNI+g6qzIU26KvCHq4ZAofSZ6x
	 hmtgHVQPjWuKm1bQpLJ0dn+Lc/RykJpYMbzth9cArNnsD8e2RAglhdc9JT0COiFxau
	 sI6URT+ScDzVg==
Message-ID: <sashiko-outbox-280909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/8] gpu: nova-core: enable
 zerocopy_derive_union_into_bytes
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
In-Reply-To: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
 <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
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
Date: Mon, 21 Dec 2026 03:36:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: rust-analyzer missing
  zerocopy_derive_union_into_bytes cfg
--

commit 99ca9051989190ab6abd6dd0200e967ca872982b
Author: Alexandre Courbot <acourbot@nvidia.com>

gpu: nova-core: enable zerocopy_derive_union_into_bytes

This commit adds --cfg zerocopy_derive_union_into_bytes to
RUSTFLAGS_nova-core/nova_core.o so nova-core can derive zerocopy's
IntoBytes trait on #[repr(C)] unions in its GSP bindings.

Link: https://github.com/Rust-for-Linux/linux/issues/1241

> diff --git a/drivers/gpu/Makefile b/drivers/gpu/Makefile
> index e372fc02139fe..aedd16a00a502 100644
> --- a/drivers/gpu/Makefile
> +++ b/drivers/gpu/Makefile
> @@ -57,8 +57,10 @@ $(obj)/nova-core/nova_core_exports.o: private cmd_gens=
ymtypes_c =3D \
>  		$(obj)/nova-core/nova_core.o
>  endif
> =20
> -# Output nova-core's crate metadata for use by nova-drm at compile time.
> +# Output nova-core's crate metadata for use by nova-drm at compile time,=
 and
> +# allow deriving zerocopy's `IntoBytes` on `#[repr(C)]` unions in GSP bi=
ndings.
>  RUSTFLAGS_nova-core/nova_core.o +=3D \
> +	--cfg zerocopy_derive_union_into_bytes \
>  	--emit=3Dmetadata=3D$(objtree)/$(obj)/nova-core/libnova_core.rmeta

[Severity: Low]
Does make rust-analyzer need to propagate zerocopy_derive_union_into_bytes
to nova_core as well?

Because libzerocopy_derive.so is built without this cfg,
derive_into_bytes_union() in rust/zerocopy-derive/derive/into_bytes.rs
emits a compile_error! gated on #[cfg(not(zerocopy_derive_union_into_bytes)=
)]
for any union deriving IntoBytes or most_traits.

scripts/generate_rust_analyzer.py registers nova_core in generate_crates()
using only generated_cfg from include/generated/rustc_cfg, so
rust-project.json omits this cfg and rust-analyzer will report
compile_error! diagnostics on nova-core's GSP binding unions.

Note that build_crate() ignores crates_cfgs whenever an explicit cfg list
is passed, so passing this flag via --cfgs would also require merging the
two cfg lists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-dma-zer=
ocopy-v1-0-9d65b236783c@nvidia.com?part=3D3
