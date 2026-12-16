Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389045;
	b=hi/EW6R234wYpNkCtMEP+WtlobE0GRUbtPuMTLaGlmh31/7IGeUcF93FeLx/zfkOkly6
	 Osh5NTNhCkFwbHJ6lr0rfjCITxwhAJBxpbKFO06y6zMbiL6QOkDz6z4huAsT6A/jeI9hz
	 pZ2Yac/NShk0fLh7NXRpi2XyDxM3nQs1upxX3yuLlpfkSFkD27hKzkPXjdYsruokC//7M
	 Rej5sup1nl2m9IInyjW7mVn8yRaDCmQlmdwuRu3RB0LL+kae34Z/adyIXCd0i1jVHpzoa
	 CAKvZgczdFM4POX2kfquNbMTMjsxmCEV9V719VkwB6rzorfHGK33l2GkmyfOj4aSzxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sa4l48uFmubkprprtydbSSf2c1n/OA8oNO/8BV3I+NQ=;
	b=pB4rCLSRc1vcrJIC9zdly5HGkGwvwKZ1xpT4LBqMjkpw8U3hHYUZjHa5712bpOX9hf7N
	 iACBOIoP1Bep5XzNYG5dRnQVwstlawVuFxlPIDfxpbWhVuy0Vfl1s4KwvRpS79oEA3tDg
	 GhkT/YlkkFeQF0uM72VS7dn8aSHOYxQ6ilOdD/R7bygSPFhKsCWqSlEaNjYnrikL23Uzj
	 tRu39uUssDi3szwKlALYstSv+mQDU8pOxTTd3bItRRGvcmiy3aiwKWwvjbyow+3pEhhwU
	 mAb3aoZ4JBNfAmmZ1IhggxY8BgOBZI+349IuvS2DfmqvPZX4biqU9+e1rjbhcKDdzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV44y+dA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EAB606A33B
	for <nova-gpu@lists.linux.dev>; Wed, 16 Dec 2026 02:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV44y+dA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92DE21F00936;
	Wed, 16 Dec 2026 02:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389045;
	bh=Sa4l48uFmubkprprtydbSSf2c1n/OA8oNO/8BV3I+NQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lV44y+dASCFj/KJ1/Tm21T+2OOBVUqdBU2zJQJz1/KFjPRIAAz5rAD84ImRgTU3t5
	 JmFkR9xEpI6gSccUQpgBkCBev5u97VjMxCYXtvF6XMs8siVtWGWW9F1olMtM+9CO3v
	 X0hixLpqdz0VXjPFEeajHHWrL/jyLeG87mwgNw6WUhuOU3km42oJlhcuABvpJ+c/TW
	 eegRAGkpxSC7ZDcSCfa9qtFHDlMQe/UHWKxWmn7zgnBfRmyqFjCQNVFTsv/8DNx2CP
	 xW4VAbVjFmG5NQzSCj6PcQfj9zPoHatyeVNJhxHG6opIfMas6pnb9x1aA54fEY+zY5
	 xRLGdZheZnB9g==
Message-ID: <sashiko-outbox-271904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/18] gpu: nova-core: gsp: add the GSP_INIT command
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
In-Reply-To: <20261216-b4-r000-switch-v3-4-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
 <20261216-b4-r000-switch-v3-4-613f7bf5ec08@nvidia.com>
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
Date: Wed, 16 Dec 2026 02:44:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: non-yielding 15s udelay busy-wait polling
  GspInit completion
--

commit 2fcfd13f7ccb2ad1f4f89f1686d8a7ac7b064e4d
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: add the GSP_INIT command and its reply

This commit adds the GSP_INIT GMC command, fills its NVKV request from
the PCI device, and decodes its reply into GspStaticInfo.

> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> new file mode 100644
> index 0000000000000..b0058398b3d0e
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
> @@ -0,0 +1,132 @@

[ ... ]

> +impl CommandToGsp for GspInit {
> +    const COMMAND: GmcCommandId =3D GmcCommandId::GspInit;
> +    /// Largest reply that the driver accepts, in bytes.
> +    const MAX_REPLY_SIZE: u32 =3D cv!(GMC_MAX_PAYLOAD_SIZE);
> +    /// `GspInit` can take longer than 5 seconds to complete on some SKU=
s.
> +    const COMPLETION_TIMEOUT: Delta =3D Delta::from_secs(15);

[Severity: Medium]
As reported by Eliot Courtney on v2 [1], does waiting up to 15 seconds
for GspInit completion busy-wait the CPU in udelay(1)?

CmdqInner::await_gmc_reply() passes COMPLETION_TIMEOUT to
CmdqInner::wait_for_msg(), which polls via read_poll_timeout() with a
1-microsecond delta.  Because fsleep() uses udelay() for 10 microseconds
or less, read_poll_timeout() spins without sleeping or cond_resched().

On CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY kernels, a GspInit
wait over 5 seconds on slower SKUs (or 15 seconds on timeout) monopolizes
a CPU while holding the Cmdq mutex, starving runnable tasks and risking
RCU stall or soft-lockup warnings.

Could the polling interval be configurable per command or derived from
the timeout so fsleep() sleeps with usleep_range() instead?

[1] https://lore.kernel.org/r/DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-r000-sw=
itch-v3-0-613f7bf5ec08@nvidia.com?part=3D4
