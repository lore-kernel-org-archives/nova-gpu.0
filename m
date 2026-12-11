Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970910;
	b=RtTHaQ6erri8bB+dJmHdKLp1+QQKCDfaw/pJOJLyHBX3ZWqXhKPVIAEq+jDb+v4l9bME
	 15AztoKRDaDwLeGH/bMrwKdUq/6X0Qs6loyIsaWF4az0CT/ICxP3aW1pImuXNxCcWk7wd
	 etUzZFOZWUbQCatrdqSyeU2hKa+XKHa7i0jtQOGKVCWakcGJpAWYc/XB3DYXB5aa7b9cn
	 e16yyIbxQOkfg/z56UuHF8tywreUMzejYYxyRVzQfSWXRl06jzLgPqzHddsmwHSr1USjZ
	 9Kerql0vEqT33w3cuqbgzaRDUijZGFAMinhl828pA0WPvk86ENiVr7vINT5a2Y3yeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5+Bi3IQDsqiMXXbJB4WgP3kJLjBC0jaYglUYpZzimfw=;
	b=mDAJcaNYvkDynj7urSjQYwL6sLZDtri6Roo5ONLLlCmspSmnsvHJY3EXy3/E4T3qWRZw
	 j96yCkVtqgxmdy2MRcrjLH8njqzKvce5Q5BiQ6Ma13wz+lLHdeZD4eqGNp/Lu8ft54dbD
	 XCWxVmtyj91lAic10sQXOm6WLGhDq5WUh/O2b94lMwyKhBnPv+2THLRBfqTA+KyXVAi2K
	 /gXbaLm7Oz+83ySiRjWxxsJNUD4RZcTo//a4a3tRh+B1VwEUQeXkovmGf2CNy2HcM75ST
	 HShqu6khDtDBcdvt4Ov1xR48R4JI6LLpdKKVq+wCCXLPwI+UMcE0MIeW01SnCuM1TPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUAZraSH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0579F606A325
	for <nova-gpu@lists.linux.dev>; Fri, 11 Dec 2026 06:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUAZraSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626B11F00A10;
	Fri, 11 Dec 2026 06:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970909;
	bh=5+Bi3IQDsqiMXXbJB4WgP3kJLjBC0jaYglUYpZzimfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUAZraSH8fPAg59G3V1VnNbUXJ5B5KdQclJrvSEA4ddhW5LEWJa3XZW6NA6m36x0k
	 9byIP3dsS4pDfl+ccXvCsUC7oaYtNEHUnN+jYHzXXJa524DURD69uBWBQGtCgHdrTj
	 IEyQB/Fdbs24KAlLp/WdxJo5V/1utI+TbbenthfCa/J0cRnupg3p+JjQyWuXpL7p3l
	 XaYQSh3QFjRGfLpSEZlOIr0dCi5aTGlPojTOeLZmLHpQXGHUxqooWCDE+VRJ8oh8bX
	 Wf+G+9gtdytcfZ6+X36uddK6LjD5/3VC3Gj7RhS2tapEb3kCBsRNvf1CgPyqEMCVqq
	 EqYxAvRf3GdSw==
Message-ID: <sashiko-outbox-262710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/17] gpu: nova-core: sbuffer: add len and
 flush_into_kvvec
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
In-Reply-To: <20261211-b4-r000-switch-v2-2-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-2-0b869dcbefec@nvidia.com>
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
Date: Fri, 11 Dec 2026 06:35:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: unfulfilled expect(dead_code) on
  SBufferIter::len()
--

commit 9895aa8c16d1ee0f0327969ef670116cb4db1631
Author: Alexandre Courbot <acourbot@nvidia.com>

gpu: nova-core: sbuffer: add len and flush_into_kvvec

This commit adds SBufferIter::len() and SBufferIter::flush_into_kvvec() for
cloneable reader iterators so callers can flush a discontiguous byte buffer
into a single preallocated KVVec<T>.

> diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbu=
ffer.rs
> index b8c01104c2558..fdcda7b886de7 100644
> --- a/drivers/gpu/nova-core/sbuffer.rs
> +++ b/drivers/gpu/nova-core/sbuffer.rs
> @@ -178,6 +178,44 @@ pub(crate) fn flush_into_kvec(&mut self, flags: kern=
el::alloc::Flags) -> Result<
>      }
>  }
> =20
> +impl<'a, I> SBufferIter<I>
> +where
> +    I: Iterator<Item =3D &'a [u8]> + Clone,
> +{
> +    /// Returns the number of remaining bytes in this buffer.
> +    #[expect(dead_code)]
> +    pub(crate) fn len(&self) -> usize {
> +        self.cur_slice.map_or(0, <[u8]>::len) + self.slices.clone().map(=
<[u8]>::len).sum::<usize>()
> +    }
> +
> +    /// Reads all remaining data into a [`KVVec`] of `T` (which must be =
non-zero sized).
> +    ///
> +    /// `self` will be empty after this operation.
> +    ///
> +    /// # Errors
> +    ///
> +    /// - `EINVAL` if the remaining byte length is not a multiple of `si=
ze_of::<T>()`.
> +    /// - `ENOMEM` if the [`KVVec`] cannot be allocated.
> +    #[expect(dead_code)]
> +    pub(crate) fn flush_into_kvvec<T>(&mut self, flags: kernel::alloc::F=
lags) -> Result<KVVec<T>>
> +    where
> +        T: Zeroable + FromBytes + IntoBytes,
> +    {
> +        const_assert!(size_of::<T>() !=3D 0, "size of T cannot be zero");
> +        let elem_size =3D size_of::<T>();
> +        let len =3D self.len();

[Severity: Medium]
Does #[expect(dead_code)] on SBufferIter::len() trigger an
unfulfilled_lint_expectations warning when building this commit?

Because flush_into_kvvec() calls self.len(), rustc marks len() as live
during dead-code analysis even though flush_into_kvvec() itself has
#[expect(dead_code)].  With CONFIG_WERROR=3Dy or W=3De, this fails the build
and breaks git bisect at this commit.

This is later resolved by commit "gpu: nova-core: gsp: add the GSP_INIT
command and its reply", which removes #[expect(dead_code)] from both
methods, so dropping #[expect(dead_code)] from len() here keeps this patch
buildable on its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-r000-sw=
itch-v2-0-0b869dcbefec@nvidia.com?part=3D2
