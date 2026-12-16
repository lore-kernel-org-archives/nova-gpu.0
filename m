Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388853;
	b=GRRMeK3qUkwEMlAtyBR6ZD3A2GKxO5I2pSp8Rq/crrPxVp3cs/+j7eOiO7NYgIM1HEbV
	 lz+XXKueVG0LsDP9e330IqHmYnklPLOiUTDRR5EioFrvZTgThR+H6C+++Ceb8uYh1XySU
	 6nCwU9jUMBUQc0Rzdt7I/nkaB/uJZYmJyeJioAUL6t/bne7V3MqV6ZEzXZfooAjN8oUL3
	 MmnTtbgohmx0H63nduWyqbbk3Z7MlL8ldkzpMHNs/XJEiRnZ0hVSmBx2ZUjA7TMxOKdQF
	 6O6qmMEePFv54OhKjqmxJo3jXCLlQliY3G0OVYaD1VQ7rMqZyoTCy4PYsxRT5ftYcxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DC6qc1UahG4l/Kbxe+Ap+cZwFicp7XmQL2kixNdUDxU=;
	b=mZPNTezxjQec0x1DUubPHfZiCRnW5CykqpqVZ+qoVPo1wsOzzLQ+bE8XBhxiRL9an1aj
	 ACPehGdYYY/RNTCfqz2DLDoQJFLT3Is9W3QgiLj72nM3EcfblHJkOstrtTlfACahfX/4q
	 uHrtWqO9T3aiIa9q1hyzJ2daF95jbIbsbtYPwL4a0+/8x1UrWdS9wZVJQJ4xLTzBKESaN
	 6NWtBXv8v6tQpk//rAQVlCZlMOJLl9TzRgTWX0MyFLA0KxVxsIr/ONViGy03K17Rpx5QE
	 72MzNHDQ2Tk5rtxJraynH2bWjANTu+k8+kztge2QPfwEPo6veKQI+TTLodFwPXNghcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvVD1rll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447EC606A33B
	for <nova-gpu@lists.linux.dev>; Wed, 16 Dec 2026 02:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvVD1rll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4331D1F00936;
	Wed, 16 Dec 2026 02:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388852;
	bh=DC6qc1UahG4l/Kbxe+Ap+cZwFicp7XmQL2kixNdUDxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HvVD1rll3RK657R9MV9Lfprd0j22EtpAX6qAka8b5q/Y2ZFrH2Z4lb2SzTAMXXIe8
	 q0nCvMHVgTTrEsE9rCl5wC07d/Y4DSwJsaHQIH16xbuW/mGMS7ipxBEujQHc8zwdHD
	 lMq2OWvd+zIyNBVGikJpoO2JjRSNWQ/TLHQEJkYLwuyYmMFeGxb0udxyePbAqAk8Ng
	 xmfpiJTMzgadGlcw2XEqcnHGuaUor/ERelN58Qyfb/Jio0MxxqQkYwOsE0EBHAE3EC
	 DLZzb9eNKjFfjbE0i9Yi8JToJEC4QNKO884RpygnXKBCE9MUyYTuNPa2IPMbn35f4d
	 BQ5SN1SW3nrjA==
Message-ID: <sashiko-outbox-271900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/18] gpu: nova-core: gsp: drain the message queue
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
In-Reply-To: <20261216-b4-r000-switch-v3-12-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
 <20261216-b4-r000-switch-v3-12-613f7bf5ec08@nvidia.com>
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
Date: Wed, 16 Dec 2026 02:40:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: unbounded cmdq.drain() bypasses
  shutdown_gsp() timeout
--

commit e83ad9f4f4e2e79dd9f911c56ecc6ae78c9b230c
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend

This commit replaces gsp_falcon.wait_for_processor_suspend() in
Gsp::shutdown_gsp() with an inline read_poll_timeout() loop that calls
cmdq.drain() on each iteration while waiting for the GSP to suspend.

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
As reported by Eliot Courtney on v1 [1], can the unbounded cmdq.drain()
call here bypass the 5-second suspend timeout?

read_poll_timeout() only checks its timeout and sleeps after the closure
returns, while CmdqInner::drain() loops unconditionally over
consume_element(Delta::ZERO, ...) until the queue is empty or fails,
advancing cpu_read_ptr without yielding or checking a deadline.

If misbehaving GSP firmware fails to suspend and keeps posting valid
messages, drain() spins forever holding Cmdq::inner.  This hangs
Gsp::shutdown_gsp() and device unbind, preventing Gsp::unload() from
running unload_bundle to reset the GSP.

Bounding drain() with a monotonic deadline (like
CmdqInner::await_msg_with()) or a per-call message cap would keep the
5-second timeout effective.

[1] https://lore.kernel.org/r/DNBO1S1E1492.31ZNAOWG9Q72U@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-r000-sw=
itch-v3-0-613f7bf5ec08@nvidia.com?part=3D12
