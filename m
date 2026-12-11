Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950361;
	b=SJEzSTXA4pKRPI4swKrLRHNhjCZb94W+7bMCmQsG/iFPmvpc42Pbp098bS6ued3NbjKX
	 0Db8HNCmR6WI113LSUl/YIhlO0XVZEsHVNeD2KhS47vTFAinZSwbHEYDQEO6QCRRAMFMh
	 3gLlvcLfQwaeXlvJA5ruUkqGOGCLJW+CFYrtx7B9ZuWU/N04JNWmb8sKT9LiT0p1oCsX4
	 uXCpYARtWW7WLCqsdYA8BUKBqW4qGEwHL74qmg6nbeJZu9OLzeDjiHiw/926609qICuS1
	 5JbS6L9v0r/2nVQWnQt1CVn4crHrcxKf/Awdd6LGJKiL96+PDZvalc/O/pYGGw4ihOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950361;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID;
	bh=5AyAAZ8k536tTEgraYQHjA7rsyY+GNqPdHRuVUJ/tLs=;
	b=w6EplhsoQWeFFHjkv+ofFqbnWBbWet0gkLsReV5X20OKFqI4bWQjgP5c0A8hGJBSaVnJ
	 CR/6P6egoiyvaDTJnrQDjQSdX2uGl9kOCi2ooNfpVTugfZm2LP8C29lvYMOBZWEJH5f75
	 owhGK91zK1BM8ti7fjvLzIWSqijJhdrQ3Lr4Fw2UL7PyuiBv1R6c0nihKR4lzsH+aeh0r
	 BvwpM58cbTnzbEYmVwyaHNJsFpQudAN+KDxJu6blk0UNhh0TA6SDFQgi/6Pgar1L+yzNP
	 AobYu3DHdBEXZThI2vEYuFWmlB/cciiEEymJlQD/juosHvcGnABxubjVZwlhrb//ahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=soHlMpR2;
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0081606A327
	for <nova-gpu@lists.linux.dev>; Fri, 11 Dec 2026 00:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0081606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=soHlMpR2
X-Envelope-To: nova-gpu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=PuFGpOrxdl/xKo0BP9Fp2r5Am6T3NMsbycKsv98HOQ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796950357; v=1; x=1797555157;
 b=soHlMpR2jPCMdUza1RLbJ2yivwahCH1U3kiQq8LZSRGdumaZVI78Dzg1B+u8ONA48Xz9uWkm
 Jkc7z6X4VDARa2X1J05e432iAv5PH3UHY8HJKCwWly03Op9tS+/0XahzSPQNipC2kiiH2upn+FR
 Yk9Rq3N93vFgattBhtESHk54=
X-Envelope-To: nova-gpu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4e0e216b8aa219e4;
	Fri, 11 Dec 2026 00:52:37 +0000
X-Mizu-Trace-ID: 4e0e216b8aa219e4
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Özkan <work@onurozkan.dev>, Alvin Sun <alvin.sun@linux.dev>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: drm: expose pinned registration data
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
References: <20261209161032.1613851-1-dakr@kernel.org>
Date: Fri, 11 Dec 2026 00:52:37 +0000
Message-ID: <63ead6cf8cf536b2.1796950357@smtp.migadu.com>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list

On Wed,  9 Dec 2026 17:10:17 +0100 Danilo Krummrich <dakr@kernel.org> wrote:
> DriverFile::open() receives an ordinary shared reference to registration
> data, so drivers cannot use pin-init's with_project_ref() to project
> self-referential fields together and preserve their lifetime
> relationships.
>
> Registration structurally pins its data from initialization until the
> data is dropped. Expose this guarantee by passing Pin<&RegistrationData>
> through registration_data_with() and DriverFile::open().
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

I rebased my Tyr VM/BO ioctl series onto the latest drm-rust-next on top
of this patch. Tyr boots and passes the Panthor GEM and VM IGT tests on
my RK3588S board.

Tested-by: Alvin Sun <alvin.sun@linux.dev>

Best regards,
Alvin
