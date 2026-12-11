Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970066;
	b=dF22yMMsljgiZHyiycNwPhgM1+Fy7WjsZc6kSJheUhywmOyOF9d6rpkfhxJEuaNIFVuD
	 jyk0vtYKGxApLC+hU5MSh6vXbcNP6Ox3iS6bc4tfdwhMr8VGoAzu+NuMPh+/GRrRrKQqL
	 v1eQBL+vyfkCwK/4k3wh36axDfzfFQEBHoJ/vROD3zS/yvT+WsBBYddWtGTST41zgmYYq
	 b/Iq22nbP0Ma/5fh+6YELlIcEYPEmO4HOKSaLE/s/vit9bsnDWM79eYptjVN8Eby8XrZc
	 MQZVYqT5F5eyL2gXFEujr0sYomk/bKDe2p7vBU32YnEylWcdDzaCQ0Xybg41VvCrPmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mH0cvyOogd5n3VC9KrbCO2NvyO01o8BgAXR2s0yPAtc=;
	b=BYrOzuihXmvP0wQW51ByqqgkPYKVR9gBkhIx2nNmtVWdhGOEK5VavrrWw+ECZpr8DYMM
	 xaWDA/rDZD0Qgf1mLYDBKNmcLPPsbjdPtF4O0rdeBXzSDQNqMcpawTa6qFsg61LtgCaf2
	 OzxRTXFAWofwrc0haqywxxRd+X1MIcbJIkRaYz2lDC4EoBQFJxWpTdHX/GfoRDT2QGFYQ
	 VBZyNdCvhI1bn+HBDjmbRaXs13FZnspjHz3EfI7Ml0WD05oWSfA5BMshRp05oFxgKTbud
	 8OuiiifVufDmp1suagwEpsoAWJZtV01lQuq5JqziFLFNrBynoknuU/jAXJOFAmBFakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egG7Dgr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4928A606A680
	for <nova-gpu@lists.linux.dev>; Fri, 11 Dec 2026 06:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egG7Dgr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFB11F0092B;
	Fri, 11 Dec 2026 06:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970066;
	bh=mH0cvyOogd5n3VC9KrbCO2NvyO01o8BgAXR2s0yPAtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=egG7Dgr1hBMY0cu1fZzZ/s13A6fN0omkPHaEBgmcyLuShaDozRUx8RENjv8OZe/jb
	 qtwfnG9z/470iZHASvgZfXIIGjGWVmLPvzwyQBkEiu7I62HpcHpl1IvjO3/lG4yuCB
	 ruk33bkJnIFwT5dbmngHwSaV35MAew+3xaS8JbqQ0YUmgT+sU2im5HbxMZZqeL9ksL
	 NcbixJCrR93K6zId2/p5TdQrLmu5TUfMbFgV2MFli8y3TMYeK9BVEmIvKIWWSHaRdr
	 3mbdhSMXW6/nd3arKCa8pvwaXobH3K+/gjZLnw0xvBKH//OMgxwM3NCUVWalIS51Lb
	 jUlScylIU+OXQ==
Message-ID: <sashiko-outbox-262663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/17] gpu: nova-core: gsp: delete the GSP sequencer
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
In-Reply-To: <20261211-b4-r000-switch-v2-15-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-15-0b869dcbefec@nvidia.com>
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
Date: Fri, 11 Dec 2026 06:21:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gpu: nova-core: missing closing brace in sbuffer.rs breaks
  build
--

commit 5679b843f9b241f9244131de6926bed1b2bf9a68
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: delete the GSP sequencer

This commit deletes the unused GSP sequencer module along with its firmware
wrapper types, the post_boot HAL hook, and SBufferIter::flush_into_kvec().

> diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbu=
ffer.rs
> index 3cc77d114a186..2cc9b430bc2b6 100644
> --- a/drivers/gpu/nova-core/sbuffer.rs
> +++ b/drivers/gpu/nova-core/sbuffer.rs
> @@ -161,23 +161,6 @@ pub(crate) fn read_exact(&mut self, mut dst: &mut [u=
8]) -> Result {
>          Ok(())
>      }
> =20
> -    /// Read all the remaining data into a [`KVec`].
> -    ///
> -    /// `self` will be empty after this operation.
> -    pub(crate) fn flush_into_kvec(&mut self, flags: kernel::alloc::Flags=
) -> Result<KVec<u8>> {
> -        let mut buf =3D KVec::<u8>::new();
> -
> -        if let Some(slice) =3D core::mem::take(&mut self.cur_slice) {
> -            buf.extend_from_slice(slice, flags)?;
> -        }
> -        for slice in &mut self.slices {
> -            buf.extend_from_slice(slice, flags)?;
> -        }
> -
> -        Ok(buf)
> -    }
> -}
> -
>  impl<'a, I> SBufferIter<I>
>  where
>      I: Iterator<Item =3D &'a [u8]> + Clone,

[Severity: High]
Does removing the closing brace here leave the enclosing SBufferIter impl
block unclosed?  That nests the next impl block inside it and breaks the
nova-core build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-r000-sw=
itch-v2-0-0b869dcbefec@nvidia.com?part=3D15
