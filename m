Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796586431;
	b=2TI2LFlKjdATpMrXSscjGIdOZvuUiX+Kd13BZynqYmFEVpqBePYGd5JtH2nWbY/6gGOx
	 bl0SZoBTgLqUwYNVFVm9Bf5swbnUy+LGsEElcjv4wHgKOc5u4rY69Z+sfUFy/7FLz5bT5
	 jPtq5uPw0grEM4KkA6Oc0ya+YzEwok7Ym12JoiUERIHBZNpnZwqLT355CvvZRB+m2dvNr
	 KXN+3jkc1FboMefpg3HlK8psMXa8QdFHQuYVkrbFCfkVwvZQkuWOuQr7qommhCwYszqK4
	 k6wibBsgWl3GuJ0hipIHMxQAOr64lDQFS1l3FkdRByx/Si0gHgRKu9L5Tt7nWJMMRIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
	b=A6z5jHDLMg3i809tsTApi+99dzMgiOwuF3SEVfSrO4N00JuAjRglBOZ/hnosNysd/24F
	 rIKbUZZp84bwoW54nAj1HCvD8wCMZVMiiPgk55mha6JNJQsN6UBV//vnNuGlF4Dh9RUOW
	 s7UdC/iiK2zrsN985B34clTwnCsurHqVOW0zdCcQ44Bf6umSziaLxp5wEmq4tm35Xk8Iu
	 DNEoobpNbjzk4FLjhecdez58WrIZjGNxK5gBgyOwsYEhg0zgccuAe2xzxoCxfWMV44TRN
	 lzpja99h1KZZ6LW5AtF4C3h7CKGMR2LJo2NjVHwR3oCOWfwUiYGaKLORzb/mhzf19CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebePpCZD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E214606A31F
	for <nova-gpu@lists.linux.dev>; Sun,  6 Dec 2026 19:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E214606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebePpCZD
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02653366bso340221fa.3
        for <nova-gpu@lists.linux.dev>; Sun, 06 Dec 2026 11:47:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796586430; cv=none;
        d=google.com; s=arc-20260327;
        b=YIoSRGc8Fp6Dh2FNYSwROM+FDFFAdV7PC67PUQNvzrdBp2iOGLUQvtiNIa6QmHwX9K
         6PNVL+ueU/xtx0B4H/oujN17IWTITR0BwhZtHhADs2VZO2wltr3E4VJCl8jwBpzbWZoc
         tA25fj6ouW+LJGb2m8MZOhOODMW+hiT2vrXxz8OyIZUz32ZCE0IBuoDq1QNVKJiiu+9S
         4zknTjiczhWLVlAwMmXt6SpCvMyDV1LK7Q+IiTeNTFlnB9DySyFEgR8lZGqmaz9mL9T/
         PR7V4bGmunr/dQzrD2UnDt7Mud8TxBcIyaP8X26i+3ddLkG82CRZtN5sDo005Yk7uXw6
         GvKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
        fh=4EjMCD10gdoFDq8lWCj//+Yb+H1FqNjmEt1JYYGCMkY=;
        b=Ev8LWVX0yZ/Mo2a4qq6D8heR3PXKycDOfCJFTXCLtWq3TGNWV1EWIrYNecSOWK3UR0
         hSQh7Ok54G2tupf31L9MFqVvXLqAY/QlqobfYmSU9FI+d2kjFUBK9sPxfce1ta2yWOjp
         nYGpRW6qKRZX3wKb1bs189zVX5IwTSjLrp4z5iFtVNtVFhQrxjy6ANeWwa+4XBqcYZ8/
         1mMuc0MF/SuCjjptCjJKRkMQROCwzwe/v8nn4JOW9M207ImmKr1esvzC7OuSWLF4eP4T
         LxPZdGwiVn5X6hYo6GXklEGmZfDcIKwlSZ40ubpVuKNgXRCTjHNaHImmXy1qYtlHIgFj
         V9aw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796586430; x=1797191230; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
        b=ebePpCZD2gSONuH629GPdnyqIjCj+jv0juMOxAOn6qk6LP/LgRW5LHLZvAtUwXAOuk
         6833x2183G/VqqN9rWhF50x66mli/6N0XbUpY5TXg0vQCPjszYrO8S6a7v783he9i6Ri
         KvcOwhncgtBriipMHki/ArWiJob4acU2w4XVuxaJ3ABOmvL2xd8cugCvr7yyf2tBoDDS
         7vsxOK+TDTqIyc4gvrdtvKhO9QSZJzY3PDpuZR2jI73fVnGLvW9h9+ArHpvpnPkt7zF1
         LpWqLamcTiz4wjhge53gD5xp5vgwD0SxK7YypZHMu39TvgruGFbgWy31xjglSuovkY/F
         nYyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586430; x=1797191230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/p5YbWvPfoFpxQ4PCaEq6Ko0dfJE3oYsLJ8g1WimtZs=;
        b=hJ+4BTAAzxYPYMyauiMS5Lli8R15+wGwy0fAirtbvpaXq2y9vRYf1cs+IkQWRxhiE6
         bmWVDi9wEJWA+/1BLVUnv4UPqrKaJ/LyLA3uE3zyD4gWjDmUKNVXN5Y/nvYw3tvCeOxk
         DJNb9c6hKEcxAGV/I/8UAY+qY4Ya8QhpdON5XJ70MHRHPPnP1XuwoJK52Pzy5J8B4+Ry
         nGNUI/hQJbMmgN2WRqn1ctPiCmnHQId7JipkHt9oKw2kdlzkmpWLpCeftzr+nbbImNMz
         0TVqyhICXQhCWJXyAbU4hFrCc1mjVuIgMKOeVg7x0tE7q8Ia6l0xkUTemgY5Orwbkjtq
         y5IQ==
X-Forwarded-Encrypted: i=1; AL+hErGtjf+xkDLTicjp8vuJGhtOaF2aykPmPRLA0QfeSo9FhxDI+WuV1OrN93WILuuq4gU5w4yLWgpAxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHahjRpI6d84+oJLfeLWe3jbFwCvfovgvKcTiOOmgqL1HxRLtoW
	XcZXc5cStgoslN/pmpGEmmMXNztTmaApf7lUiqEQCUQx8RWqIwtHKfhCQpCc/0B02jXBKUFbYmS
	c2lYFtzSgfMqOv2XWrU7NshsnXy2XPQ8=
X-Gm-Gg: AZFdTZfq6NHofdZimr9Ycm8nyW2WIETsL/zsIpI6FYs+1Xw4lnHNO7Hq3XTNDXQ4Pbr
	CoMurFe+8tMXXjnPQUxXY5Rojlc1S6AEtqPVXclpXom12cMiBUfJ0EiMKkS2m9koFhk18t7CC/u
	Cl7AhDMZrNAoEeDX8wQtP6ktCd6l7YSsTdWl1tdM8jjt0cm38utCXA15i5M0BqRSatk5C9C2e7d
	yoFc/tmwpuxPXDN+4mMe8BVTMRn5v2GWD+zXNqai37prmVUbzIHkI+V6S0Ic0PoDf7tlWwh5dfT
	nF0xK98C/GWFAYaIQHqpQfWSNS34uio1ot1qQANaPfNH4fZSeAaER/NCgosWaaiAtseWnRL/psB
	FQP35Xt723u3ShuRViywz/I+p1bAWAf2OJp5NLHOQHYsrQq0cpR+okYwT+feud0ah+Kh/J+6KYZ
	0+epIFp4VDHZgHUBd1eq+DCocEZDocrOukLWb4hFltOXmEMsvq6HICdUE4C8/f5u4tLZDb+y1GN
	P6w6GSP/VUjz5Xg9fJj+Cmpa8TSFWqWKpEK46fTSm1ZJ80OByKpQU4BJ9OzwGu8cy8v33Udew==
X-Received: by 2002:a05:6512:1114:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c38b9329demr1709166e87.0.1796586429457; Sun, 06 Dec 2026
 11:47:09 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com> <tencent_DD14C9B737B5E33E88714C74BA1B4A3FB20A@qq.com>
In-Reply-To: <tencent_DD14C9B737B5E33E88714C74BA1B4A3FB20A@qq.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 6 Dec 2026 20:46:56 +0100
X-Gm-Features: Aa3M54ojTCDD9i_RL19gr6nXTMqjDddyuOCKTILLpFCFa8BwwHnR1u0v9FSbotA
Message-ID: <CANiq72mexuQUM-i5mOnDY_nf+efy4ojY-J+ayyybt=TyUhSmqg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Shuai Liu <847807867@qq.com>
Cc: michaelkongboming@gmail.com, rust-for-linux@vger.kernel.org, 
	acourbot@nvidia.com, gary@garyguo.net, yury.norov@gmail.com, ojeda@kernel.org, 
	dakr@kernel.org, aliceryhl@google.com, boqun@kernel.org, lossin@kernel.org, 
	a.hindborg@kernel.org, tmgross@umich.edu, daniel.almeida@collabora.com, 
	nova-gpu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:46=E2=80=AFAM Shuai Liu <847807867@qq.com> wrote:
>
> Regarding your note about a preferred way to test compile-failure: there
> is an in-tree precedent for compile-fail testing via rustdoc doctests,
> rust/kernel/types/for_lt.rs uses `compile_fail` on a doctest, and
> `make rustdoc` checks those blocks.

We don't have support for `compile_fail` yet -- that example is also
`ignore` for that reason.

So I would suggest doing the same here, so that when we introduce
support we can remove the `ignore`s.

By the way, the doctests in general aren't checked by `make rustdoc`,
that target is intended to render the docs. But we do convert doctests
into KUnit tests as part of the normal build when enabled.

Thanks!

Cheers,
Miguel
