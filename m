Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497379;
	b=jXkJDVT948nDc0qUoUwEpMipHmJqVjeu5ijHDwEhWW0Xr0os1wTiLDQCS+AV966dpMZ9
	 E1pi9kO0t3A6tnbhucfqdppHozhqTJkNKlGrJyXVCz1Yi1bfl17aqm1UENMkKuVC2sOZw
	 ooOR1EwocRbSsWqxkyK33rCbP7jJ1aI1FL5Yo+VGe4GcsrSVGkrXK1MC0T6dRGxyA/nje
	 Ql63oZ53rP0uvqkqlIKkxmrFT8IRxPYqTx4z8mVhXSSDZxAVq31xssZ/8NebFwrx+/05w
	 2J0t/1xSHbN8yEXBVOtw4Ie7VHmX0s6CnftgCYsOAN0CkhoBKuIsxizBIe4mbPo0AcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ocYxO4vRZi4s3rb+BRR+q+FCII6sgdSjr5upxeoK4cs=;
	b=eNDkOqvgn9Unr7ji+Ew8ZW5wxs6fPPS6HQ6FXWGj1/o1o/DXqzWvneCmtCdSP3lBiwK6
	 UfflNa893hUxNYuUaqU6MZLk3HMIDUpZTuNbmioR0MMknZmustnyg0q2YGmdbyTj1DFIj
	 GjWenDCiTT28cx17Llev3Lir6ztQKRvkQhg0JoUT+l6XVa4je3zLBn799waabCecoIKJy
	 DEKaty6CE3Y8mS1+aBgA1WIR4+m3v6jcIkyiZBa3dQ9BGPQFrgrNs++71/GctqVrdPelK
	 dtJ4nm8Sv7DaqY4YAhUrtt3WVIfwhvn60eVwLX79Kom1FvzAbTPhN4lGZba1O6WLA4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNI3sxZx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C59B606A680
	for <nova-gpu@lists.linux.dev>; Thu, 17 Dec 2026 08:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNI3sxZx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2582A1F01564;
	Thu, 17 Dec 2026 08:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497378;
	bh=ocYxO4vRZi4s3rb+BRR+q+FCII6sgdSjr5upxeoK4cs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNI3sxZxkMCT9/JZa2inayXznUEwo1qbM3RNZHTY5tu7xf+rr4KNDJbrC9ecGxmso
	 rDkfBa4vT4NlgMgI6Fdfj49CdqVa/LR/uQNhWZK74zjQRfl55AlIUAZpWQi6P0OS2V
	 Wpwzda6YD5czK0WfqcGKXwSZ4i21fCQ66P3ovfXqHy6OJr3czaOMFpbFGMPKdvrhqM
	 D0ZFThDwDLq+k7106tYqHselfe4ABOMV9+zFjiaLQIU4NlYZXuTEDFimUjrib+Onnv
	 3mKPncCkmZxLNuSEBh0ibqiVyqDe89MLBs1DrUDRD2+9bjGIJ48gy5kwRSOIQJr2qX
	 dxpVhWm+H42sw==
Message-ID: <sashiko-outbox-274821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/18] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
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
In-Reply-To: <20261217-b4-r000-switch-v4-12-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
 <20261217-b4-r000-switch-v4-12-5bdb5cfe3d4a@nvidia.com>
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
Date: Thu, 17 Dec 2026 08:49:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: unbounded cmdq.drain() bypasses
  shutdown_gsp() timeout
--

commit 59dcdbb994c80ae0e5b24df6e9f217ab732efd3f
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend

This commit replaces the falcon suspend wait in Gsp::shutdown_gsp() with
a poll loop that drains the GSP message queue on each iteration until the
RISC-V processor reports suspended.

> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gs=
p/boot.rs
> index 2904f1ac74593..910a653b581d5 100644
> --- a/drivers/gpu/nova-core/gsp/boot.rs
> +++ b/drivers/gpu/nova-core/gsp/boot.rs
> @@ -106,8 +106,29 @@ fn shutdown_gsp(
>          // Command to shut the GSP down.
>          cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(m=
ode))?;
> =20
> -        // Wait until GSP signals it is suspended.
> -        gsp_falcon.wait_for_processor_suspend()
> +        let mut drain_result =3D Ok(());
> +
> +        // Wait until GSP signals it is suspended. GSP-RM posts messages=
 while it suspends, and the
> +        // GSP event interrupt is already freed, so this poll drains the=
m.
> +        let res =3D read_poll_timeout(
> +            || {
> +                // Check `is_processor_suspended()` before draining to k=
eep waiting for suspend even
> +                // if draining fails on a malformed message.
> +                let suspended =3D gsp_falcon.is_processor_suspended();
> +                // Only drain if it didn't fail before.
> +                if drain_result.is_ok() {
> +                    drain_result =3D cmdq.drain();
> +                }
> +                Ok(suspended)
> +            },
> +            |suspended| *suspended,
> +            Delta::from_millis(10),
> +            Delta::from_secs(5),
> +        )
> +        .map(|_| ());

[Severity: Medium]
As reported by Eliot Courtney on v1 [1], can cmdq.drain() bypass the
5-second timeout in shutdown_gsp()?

read_poll_timeout() only checks the timeout and sleeps after the poll
closure returns.  CmdqInner::drain() loops without a deadline or message
limit using Delta::ZERO, which polls the ring directly without sleeping
and advances the CPU read pointer as each message is consumed.

If wedged GSP firmware keeps posting valid messages without suspending,
drain() spins indefinitely holding Cmdq::inner.  Gsp::unload() then
never runs unload_bundle to reset the GSP, hanging device unbind and
risking soft lockups on non-preemptible kernels.

Bounding drain() with a monotonic deadline, similar to
CmdqInner::await_msg_with(), or a per-call message cap would keep the
suspend timeout effective.

[1] https://lore.kernel.org/r/DNBO1S1E1492.31ZNAOWG9Q72U@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-r000-sw=
itch-v4-0-5bdb5cfe3d4a@nvidia.com?part=3D12
