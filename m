Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497349;
	b=2j5Dud3BK/zUH0xhPGJXznnXLwl1LHzmg+YcrDnNyXRdksWOMwENQjeDKGrMFy/mXsu0
	 aSi0mfxTKivcAtPi3Bv/CrGkyJ9VBIqwPeyk1Ke2oa02Ml4/QgxNar6ClirYlwqFwHIWh
	 3R77YZaX/kuQ3kWvM6+xlQAiZk1Lts/6jC46X5cAMnDLwKimZy5677J1TiLEYAwlYQKfc
	 cTo633GOugqxQIRsO+IDEYf7KAZ+mDtXzECn1EckqJmbO7YWCwDHFyE0Px3mLDn5CZu9a
	 6PigkNZSRv5oZ3Pdv0AIIfYuETeGmvJKvvTZrRhBVFypXnMdedv/qiFa5VnaU1a5w8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hKFSpycZ+ojd96NaISfIzj20BudYzQVa1MLMFZe8lh8=;
	b=48bcdrlSCRpWmEjdXgdyUahCTc75dVezCbXj/IGmh2NQ1v80U38Rw9MERR5WKhoYYf/q
	 IXLvINbf0pIbRabcdVJrZ2LoTaeG/prFoGf22XE6NXmdc7ztH2Eqg5Nbp9S8Yj3N4IIu8
	 Imid5xWGU7fx3b4GlvdQbQsSbeGWwlmrxdqNQTj1naVg7HmVTvV0jRnGkGDRWZ/cbKFUU
	 DK22XacLjRtJGkc3pJsr9f71F7I/lw2GJJ+4YHHsiYFhANtHV+AZmank7pHe/J0fY06hU
	 hiAM8zZR7CkQpc3UhpumxMnEcVH83D5MTK1EaManLMtDVR6cXPBZmuR6r/nO38K0bQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIyWikL6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FB5606A680
	for <nova-gpu@lists.linux.dev>; Thu, 17 Dec 2026 08:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIyWikL6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F8B1F01564;
	Thu, 17 Dec 2026 08:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497349;
	bh=hKFSpycZ+ojd96NaISfIzj20BudYzQVa1MLMFZe8lh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HIyWikL6Xapkp1+q/9K2bkoa2eMDPhPGxM+CgU5AHTf4efF+SvIKzbQ8C+tsxNHvp
	 pzA729i9clatwY1k7oEfkrO8WW32L81e1XyTz3Kjjd5MOKUcp2yOGGgmuY85PuI/8X
	 BONIX7RACa99Dzshk1vk2nQcvMbdBpMLcnTKv3UkziKSyCqRv/FDYvjkWcHbKG/njl
	 eapGziCcK0rewKTjePdfyQzYjd/XhaLA4GDwgtmQfBC32BYaTWkIwXwxbGulITV5t+
	 GZygZZXFKCA1Q+H12ve6DDqRiU5XQusE1OkohrZb+91QHKJ203hS0nxHsXveWfRR1j
	 Mzzb0nbcP16eQ==
Message-ID: <sashiko-outbox-274817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/18] gpu: nova-core: gsp: add the GSP_INIT command
 and its reply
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
In-Reply-To: <20261217-b4-r000-switch-v4-4-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
 <20261217-b4-r000-switch-v4-4-5bdb5cfe3d4a@nvidia.com>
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
Date: Thu, 17 Dec 2026 08:49:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: non-yielding 15s udelay busy-wait polling
  GspInit completion
--

commit 42e8b674ec81383d1606c15841edfae01b32d4d0
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: add the GSP_INIT command and its reply

This commit implements the GMC GSP_INIT command and its reply decoder,
encoding system information and registry keys into an NVKV request and
decoding the GSP-RM response into GspStaticInfo.

> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> new file mode 100644
> index 0000000000000..9e8f40911472a
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
> @@ -0,0 +1,134 @@

[ ... ]

> +impl CommandToGsp for GspInit {
> +    const COMMAND: GmcCommandId =3D GmcCommandId::GspInit;
> +    /// Largest reply that the driver accepts, in bytes.
> +    const MAX_REPLY_SIZE: u32 =3D cv!(GMC_MAX_PAYLOAD_SIZE);
> +    /// `GspInit` can take longer than 5 seconds to complete on some SKU=
s.
> +    const COMPLETION_TIMEOUT: Delta =3D Delta::from_secs(15);

[Severity: Medium]
As reported by Eliot Courtney on v2 [1], does waiting up to 15 seconds for
GspInit completion busy-wait in a non-yielding loop?

CmdqInner::await_gmc_reply() passes COMPLETION_TIMEOUT down to
CmdqInner::wait_for_msg(), which calls read_poll_timeout() with a 1 us
sleep delta.  For durations of 10 us or less, fsleep() uses udelay(), and
read_poll_timeout() only calls cpu_relax() without cond_resched().

On CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY kernels, this spins on
a CPU for over 5 seconds during normal boot on slower SKUs and up to 15
seconds on timeout while holding the Cmdq mutex, starving runnable tasks
and risking RCU CPU stall or soft-lockup warnings.

Could CommandToGsp specify a polling interval (or derive one from the
timeout) above 10 us so fsleep() sleeps instead of busy-waiting?

[1] https://lore.kernel.org/r/DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-r000-sw=
itch-v4-0-5bdb5cfe3d4a@nvidia.com?part=3D4
