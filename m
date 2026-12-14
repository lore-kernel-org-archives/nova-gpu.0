Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291244;
	b=iRboduvJizyTQuGijTK6Fi4L7lGhA4C0aSCHV/V0IMFt+R5J3jszXcinmmFuG119sgmd
	 dJk8KIII8QCvntUwobY68sM2EZIaKZFYRWYDCpaF7ZjQgoj2FOCkxZC7O1dvvGh8DcSzP
	 natG5XQvQVzql2WbxJOgHkGccmFTXn7gkTMv8cJ1UqmAkgEyNNK49/KXia4QLf1gyk0F+
	 IJogM935vPKi8+BlbB4h8uSE3lMxKrhhecWSWGuCYPkds8Yt52Na4G4YtxnRQqSWczh5Y
	 Jh/DVm+wdQ+d+xU6AKzLwib1j6saSRjt+64oTstsXCzjAJUv4oEDUCZyWXM393tJe2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291244;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yyf3McEQPPWeL3qfLUXjIG5nYwJ1HfPO+yAEKCGlD3E=;
	b=b3C7n/ugSVJQXL2qjiVjvfbghS5ga9mz7EE9pVVjPmMXUeLaIGaYLxy68Jmg60D1G+WN
	 ByKAn3rlLnawkFoZaxVigirl3bt2+wjT+cCWyMgTgTtI6EwGQ6L2EqT+6P/S7aWj722/8
	 jvKIOQ5OOh8nErIBGG8OibkSqQTqrUt5CG5ak4O+i1L90QdfT+9lPzxE33iHCzJTK8kNd
	 ZGnVwfUf8oSboA5tDJnAX7d3E5LJm41u3LPgdvNx4qNzEGxTDgjXG1fBSttz8TZwE2U0f
	 rSH2lMEBfzNwdHIa1/LaZrvFFAtC6ULeOZVJIag8N84d0vB6m6lgKjBrH3YMQGgt1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC65j0uK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4650606A31D
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC65j0uK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36341F00936;
	Mon, 14 Dec 2026 23:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291244;
	bh=yyf3McEQPPWeL3qfLUXjIG5nYwJ1HfPO+yAEKCGlD3E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jC65j0uK9f/1Ev0Tgw8wtNgaEnVL11gFzEaQWPR3Ld8uuvUEPO+q4hmMg8p9FtRM2
	 BHKJ+XDYZu/sCDUE10ekXfwkIAOiXQAAyLSPWd88H+NiuuzxD6YsNdPD/bBwunqQMo
	 ieugQlLwdVXYPFA1mmgIUyHPouf9CIAtqiIL8Jr29Q62fwxH8tSuIziFbOQktF3rN9
	 XMA0VPp2H/V6faLrbGRQAVHifjcbk73fUy2TamIkAwNREkqI2jLfN4QE3aRaz3kA/d
	 hF8T6ySOHZCdzS4+E1fl0PFgwXy2/yQrWKG6dcmJsOshHe18laLJGZilO72sjSQrsV
	 Ou9CSQWxK8cnw==
Message-ID: <sashiko-outbox-269615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/4] gpu: nova-core: hold the API handle in a
 NovaCore field
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timur Tabi" <ttabi@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, jhubbard@nvidia.com, ecourtney@nvidia.com, nova-gpu@lists.linux.dev
In-Reply-To: <20261214232400.2459837-3-ttabi@nvidia.com>
References: <20261214232400.2459837-1-ttabi@nvidia.com>
 <20261214232400.2459837-3-ttabi@nvidia.com>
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
Date: Mon, 14 Dec 2026 23:34:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gpu: nova-core: commit message names NovaCoreDriver instead of
  NovaCore
- [Low] gpu: nova-core: probe() SAFETY comment omits drop-order
  dependency on _reg
--

commit f39889ba46c322970701bb49f4320fcc63137ae8
Author: Timur Tabi <ttabi@nvidia.com>

gpu: nova-core: hold the API handle in a NovaCore field

This patch stores a NovaCoreApi handle in a new api field on NovaCore
and copies its fields into the auxiliary device registration in
NovaCoreDriver::probe().

> Add NovaCoreApi as a field to NovaCoreDriver, so that things other
> than the auxbus registration can access it.

[Severity: Low]
Should this say NovaCore instead of NovaCoreDriver?  The api field is
added to struct NovaCore, while NovaCoreDriver is an unmodified unit
struct.

> diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driv=
er.rs
> index 560a70c4f5a7d..8f7914d9269f1 100644
> --- a/drivers/gpu/nova-core/driver.rs
> +++ b/drivers/gpu/nova-core/driver.rs

[ ... ]

> @@ -142,17 +144,20 @@ fn probe<'bound>(
>                  Ok(())
>              }),
> =20
> -            _reg: {
> +            api: NovaCoreApi {
>                  // TODO: Use `&gpu` self-referential pin-init syntax onc=
e available.
>                  //
>                  // SAFETY: `gpu` is initialized before this expression i=
s evaluated
>                  // (`try_pin_init!()` initializes fields in initializer =
order), lives at
> -                // a pinned stable address, and is dropped after `_reg` =
(struct field
> +                // a pinned stable address, and is dropped after `api` (=
struct field
>                  // drop order).
> -                let gpu =3D unsafe {
> -                    Pin::new_unchecked(&*core::ptr::from_ref(gpu.as_ref(=
).get_ref()))
> -                };
> +                gpu: unsafe {
> +                    Pin::new_unchecked(&*core::ptr::from_ref(&*gpu))
> +                },
> +                pdev,
> +            },
> =20
> +            _reg: {
>                  // SAFETY: `NovaCore` is dropped when the device is unbo=
und;
>                  // i.e. `mem::forget()` is never called on it.
>                  unsafe {
> @@ -164,7 +169,10 @@ fn probe<'bound>(
>                          // never recycles IDs.
>                          AUXILIARY_ID_COUNTER.fetch_add(1, Relaxed),
>                          crate::MODULE_NAME,
> -                        NovaCoreApi { gpu, pdev },
> +                        NovaCoreApi {
> +                            gpu: api.gpu,
> +                            pdev: api.pdev,
> +                        },
>                      )?
>                  }
>              },

[Severity: Low]
Should this safety comment still mention that gpu must be dropped after
_reg as well as api?

_reg copies api.gpu (with its forged 'bound lifetime) into
auxiliary::Registration::new_with_lt(), whose Drop implementation
unregisters auxiliary child drivers that can dereference gpu.  Because
api itself has no Drop implementation, keeping _reg documented here
preserves the drop-order invariant against use-after-free on device
unbind if the NovaCore fields are later reordered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214232400.2459=
837-1-ttabi@nvidia.com?part=3D2
