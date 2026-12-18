Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598052;
	b=XCY3bHDaahbfR3gdObWIupaAR7jmYF7E0C1eucM5AdE3qU+Gy2ZcKohuxgxdQLtMFy63
	 EybPnRgrkDjcQZ4HeiLyp3KSOWKzqBSFmkjvH0WQl10e8phb9lzl6axb/pUxwg03oUWBg
	 5tE/itj14GW1J84RzCd2ARmIsGzhgSQ2yiLGeZ4sF0OkN5ZWKRs7cHOmBDtyXntRLkR/1
	 Dz1j7Nn0m16OLEiCEuQtL0Aiv3itcimEqHsKLR5pIfln6pJ+u7JfqPCF/HwI64aGH7zh2
	 5nGlrKpHOVHELDSBEqxGJJx0i1GxW8CAiU1ocdhCkW0OD5mAg+w4rC7JKNvAzWLCkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=njj7PifwEkPJ3wX531pqMX4L/0jHEaAl9HBowVv85cM=;
	b=z0srGVymJ9iYdwRvAo7i2LqEUPMV9VlvnaBWT4lE0A+50yjcU+3Xnx67rz+rX/5MOMnX
	 2Y7nNnpTUMxJ1NM97nTRoDliQU9v3jctlOgsG28dyMfiv8UVMqQxeZPMDw9t64S/QSzPg
	 WfuU7iAiX7OMkgvi5bG8Jb27zRoJ8RnWGecZTkcPsKIYJLUhUl1i4Q3PnoQNDyUwbhuGs
	 I28FygPl2cD1WISfTtcO9iAHblEug0av+RTiJi7rsUAQ4vTtVC6WKXzexbQXeS3COXOt7
	 cwqB1sVMDXAOD/qOEwFE74bkZYty/VxiHm5+lnmT3fJtkU7FKNr9LGJoGNIkJ3N/KBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nV8hIu4q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3F3606A33B
	for <nova-gpu@lists.linux.dev>; Fri, 18 Dec 2026 12:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nV8hIu4q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8D0B1F000D9;
	Fri, 18 Dec 2026 12:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598052;
	bh=njj7PifwEkPJ3wX531pqMX4L/0jHEaAl9HBowVv85cM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nV8hIu4qUXSseCEkhMdLrZLqwRiZGSrPMyoUgFVVya5abK0v7Irg6j9B1hCXdysUC
	 YcN78u0jUyMRg9q9i0g7pH+72jf0BHZqtIBmcpaTfMaSmHDUYB5d89whydA8mownZD
	 8mBF4dtcZH0UjOl6stozBlHE0wEwVsUoo45ea7Yjg89+EHeFl7jvRL8IWojmTOUQjz
	 VVnVIsMYK1beHWE0cAmB4QzsT6S21T02GVYQtWJiml5Jzz2uthSqoFImd8cZyGN4dN
	 fcxEMzUjsOlbvkLB3DeBJdTQ+syPfsHBREcHI5y0cP6nLS/f1IA2mVD02AB01NtTPu
	 j2r2LE0Kx2mcA==
Message-ID: <sashiko-outbox-277660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] gpu: nova-core: gsp: match GSP RPC replies by
 sequence, not just function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, ojeda@kernel.org
In-Reply-To: <20261218-r000-followups-v2-4-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-4-208594460e07@nvidia.com>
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
Date: Fri, 18 Dec 2026 12:47:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: stale function-only RPC match description in
  interrupts.rst
--

commit dddc725b0ed1b36f4b0d072e9a2ff76cbcbfe803
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: match GSP RPC replies by sequence, not just function

This commit writes the sequence number into RPC command headers and
updates CmdqInner::await_rpc_msg() to match RPC replies on both function
code and sequence number, logging and dropping stale replies.

> diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/g=
pu/nova/core/interrupts.rst
> index 27fa21f4b10fc..505a51cdf6a1a 100644
> --- a/Documentation/gpu/nova/core/interrupts.rst
> +++ b/Documentation/gpu/nova/core/interrupts.rst
> @@ -583,7 +583,8 @@ GMC replies match on command ID and sequence number, =
and GMC events arriving
>  during a wait go to the caller's handler; unclaimed replies and unknown =
command
>  IDs are logged at warning level, and other GMC events are dropped.
> =20
> -The RPC sequence number takes no part in the match.
> +RPC replies match on function code and sequence number, whereas unsolici=
ted
> +events match on function code alone.
> =20
>  The read pointer advances past every valid element, whether it matched o=
r was
>  an event. An element that fails framing or message-header validation, or

[Severity: Low]
Should the bullet list earlier in the "Draining the GSP-to-CPU queue"
section be updated to match?

Documentation/gpu/nova/core/interrupts.rst:
  * A function code that matches the awaited reply: the message is decoded =
and
    returned to the caller that sent the command.
  * Anything else is an event.

This contradicts the updated paragraph below it and omits that
CmdqInner::await_rpc_msg() logs a matching function code with a stale
sequence number at warning level and drops it rather than treating it as
an event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-r000-follo=
wups-v2-0-208594460e07@nvidia.com?part=3D4
