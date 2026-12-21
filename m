Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824813;
	b=BAg0tkVB/bdecJ8rF5rDhsgUosHUYNjyxwP/UZvTGWGKy12XaNJdzBRjjBmS772l9cFX
	 rBp12wp/LiqFTdQKB61jBPSYrJkp7ogcejwSRdeNnC8ADAZpwhMdIdBJAgoTumvqCGO/k
	 R0fsqXU+7DuLvgJTLn4wPx9cY5F4FL+rd4k5/4nKw15IrUD+2hwItadCYFl2Zo5kyqrDk
	 Qf3GG+wx4OHq0dWN+C4XrJugQ69gY/NvT/2kM5yPDtin6nmhdfCBFQgBcrB3lfqKRN4IW
	 B8Ncy8NYGjfWk0SRfIKWsWHichoUqxGfEitvPVLn/YlMLv0r8i9fspZEbvvLb+ijWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jYxCmBu6RLRxGA2MNjN3Kj70VejGx8wFHsp6TiJu31U=;
	b=Gu4EtcZ7rhFVwOm12TcvGw3htDsJpmoe/cK278t1SzqbbUPmyELIRt8knscLrlOmfXLI
	 /ZO/OBNZokuDVFqgT2jOVIoasE8bG71Q080sYhqtU2V3QmmHzZlJhiak3VbZ31IBVjn/E
	 Fspffb9sWeR3ghA2tbxsaZj72vb6rOSfhVrWnJhi7cXfQz4gBHS8Ilmf06Jj4Hl0ZhHTz
	 BJYG/Em4Y96etwXqcZZgvlsEWRmUDu0GtejDMQtlgYEa2RPbdIjEXyxwhcDYhjYkTDlJW
	 EOmn8HIaIg4TO9PtOoOKfCTFq9GxQbsBZyOM1UZLBji2rCKYvN8yBm5ZILlmA9MVTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPj9WNLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3AC606A31A
	for <nova-gpu@lists.linux.dev>; Mon, 21 Dec 2026 03:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPj9WNLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10C231F000D9;
	Mon, 21 Dec 2026 03:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797824813;
	bh=jYxCmBu6RLRxGA2MNjN3Kj70VejGx8wFHsp6TiJu31U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XPj9WNLZqt3e9boqDejH8RaFS7Mgalk8kYaHwGI2UT6W+35gMMKk1nL8AFQ4AVui3
	 mNLhiQcC0UcO9xAQAX1eOUaWOauzkZput2lovAeIuGwQoDK+94X+vaZBS26Ov6Z37q
	 LoQNDcuMdsWDessYPCEnA5m/MHmoc4fsS7nRWlDQAT4w26t59ev/q36/BqUTLqoBjh
	 QYWurSyRJhD8muuCuR3EeJd9MY9pxoZoe6zoi8ege2KO6RcA4YGByH+U+B3EIzI1Go
	 7c7KZDTQ2r0OaqageY0wfJ82Ja+W7dwaEa4M29BIpMSFu4LHqsYmUI7yGTh29m4OMX
	 j62UEAymsvWxw==
Message-ID: <sashiko-outbox-280921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] rust: dma: convert Coherent types to zerocopy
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
In-Reply-To: <20261221-b4-dma-zerocopy-v1-6-9d65b236783c@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
 <20261221-b4-dma-zerocopy-v1-6-9d65b236783c@nvidia.com>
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
Date: Mon, 21 Dec 2026 03:46:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rust: dma: missing Immutable allows atomic RMW on
  non-cacheable DMA memory
--

commit 38bc0dd207492f1092dd1ed1b148ab5b3c908c95
Author: Alexandre Courbot <acourbot@nvidia.com>

rust: dma: convert Coherent types to zerocopy

This commit replaces the kernel::transmute AsBytes and FromBytes trait
bounds on Coherent, CoherentBox, and UserSliceWriter::write_dma() with
zerocopy's IntoBytes and FromBytes traits.

Link: https://github.com/Rust-for-Linux/linux/issues/1241

> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
> index 580e1c3427bc5..2de520fd15359 100644
> --- a/rust/kernel/dma.rs
> +++ b/rust/kernel/dma.rs

[ ... ]

> @@ -523,7 +519,7 @@ pub fn from_slice(
>      }
>  }
> =20
> -impl<'a, T: AsBytes + FromBytes> CoherentBox<'a, T> {
> +impl<'a, T: IntoBytes + FromBytes> CoherentBox<'a, T> {
>      /// Same as [`CoherentBox::zeroed_slice_with_attrs`], but for a sing=
le element.
>      #[inline]
>      pub fn zeroed_with_attrs(

[Severity: Medium]
Should CoherentBox and Coherent also require zerocopy::Immutable here?

Unlike kernel::transmute::AsBytes, zerocopy's IntoBytes and FromBytes are
implemented for core::sync::atomic integer types, which omit Immutable.
Safe code can now allocate a CoherentBox<'_, AtomicU32>, dereference it,
and run atomic RMW operations directly on dma_alloc_attrs() memory.

On non-cache-coherent devices or DMA_ATTR_WRITE_COMBINE allocations,
dma_pgprot() maps this memory as non-cacheable (such as MT_NORMAL_NC on
arm64), where CPU atomic RMW instructions are architecturally
unpredictable and can livelock or trigger a synchronous external abort.

Adding zerocopy::Immutable to the CoherentBox and Coherent bounds would
preserve the interior-mutability restriction that AsBytes enforced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-dma-zer=
ocopy-v1-0-9d65b236783c@nvidia.com?part=3D6
