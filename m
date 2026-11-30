Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039312;
	b=HJeH3ce05Q5tfnHN7JybyzSWue8v1MlqRSrJrbAHBpzU7phjSC8sHwwP8NJv0QxFcFK4
	 bo0jmvGEL/S6Jvht0B4Xy1Iw0+YcRowEjZjg12yqTajKnuhyVw/wkoxZTI96vLxB144rs
	 hP42Stg7bdw/p0jZ6y+lwkip4QgXf6iOumyQVsRpOBTpUvR6+7q7kb66sWiT6pl2wgRwr
	 n2Wgy7AhSh57IPf4rxRYdsbR5AhMC2ATmhRHFGAJZYkvF0oLk0yCi0anHdkZbPpf25V/4
	 GT2/2yxup5XiqQqfAG4iqQo1ONIHVb0ED/0lt9JrKh9Bm9ogEmpRspgVyF+Ak9Y7Zow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
	b=g1P6GpvcaXiE6ffcTKCSK3s1DuP62PxkS3qoP1hSLxZKX6hYuW6QcsyH6LNHLTvLwzWL
	 crxFPxKwFPY1wDB58/U01jO/5eXspHzABd9aMIFOAYaMV5b7bBZOUosjneYun1bRMKyOP
	 xKrrtIyGSSqyZxb/SAG9l7Ns292Up7lKftGPUb9923ArF4eIf3iWbw4hJiCV+n6EJYMJJ
	 1n42FeV/uhF8N99xcQ42Y6KfSTYhsJUTrTgBn95IQIfSocg9tvUyLJF4SgRNI7UOhM0uO
	 U8ahFZYY0A98muOXkQpIXGwAvt38x6/Q75wAvQGh3NosVwjrGW1lnoCfOJk9MbnIGxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHbjragK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7127606A325
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 11:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7127606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHbjragK
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c1acfdb638so881113e87.1
        for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 03:48:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796039310; cv=none;
        d=google.com; s=arc-20260327;
        b=kodUCV8uOr8dBDVDQbL+IOSF19NkQGFTgoCsrb4ms29ZySqQF1w6XYP4UL1rYbnqhs
         ZJhk6bGJvSRvImDnu+oJZW+KDLwqRyoR9Xhm1Wql3Cte+BAkm7XAI22VPuVNwQDPDiXR
         6oQqSXdnuZ94jM7ZU3JniWTHJZLPSHtONfA6V3hzCbItyeg+8ZQwj2AHSomOhOf4EMUB
         OeaJFaEH5hI5D7qaFyBuKnJqI6tvpHerP+dYJKFysAgFlgG6muNG881/CSjTzjsEgmpX
         baMrcNsnY6/+k9OgEbQkRsxOuQGcLHlYYgmQcgE3d/8OD8DDRX2Ua78GctbG6js+S6is
         GHGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        fh=cH2Cun3Ahk0u0XYIh91EpPtKtvkv1pb9MEvQr8nRPPI=;
        b=Xl+dNttozJjBijPilE+knIZjp9wuqSi/8cBFBjsD4ZXNjDffaOy7YMnriOWHpnpwHj
         ChrP26PPXotjtA+bY0NLHjop3+e90wcqPgJVOXj4nEAAvmvNwN8zgpcYrWrUT26zYaqv
         mmjTW9BJAhYt18ssN2zptFaHIc8DxcTIVj4MUANW/gWDeb3yHqSiighNDuhuJ6F08K8b
         ++k27q7HqlXPB5xBz+SklHA/gkrd3XnDtx53CDBUFRrFO/TZLgcnKeHGMz1wssqWN02t
         iN6KckI63VQhZJMvjazRYcETkF+6qlPtpSHsUz3/zTdq+E41/H8Ccg5Vo0rkpggFysRd
         iWhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039310; x=1796644110; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        b=RHbjragK7q65VfvvkUguU4s8Fv4vRUp4rMF5WSha6HAWv5bCOCOsKOIIthjfklO3Pv
         gErFJybJHd9oabOpX5oXn1F38bGE7Wrgk4fWtBaoZhkBxYpxTVqa7DyiNuvFhnmstRV5
         vE566kVBc54bnNSiNqDm9i8jb6+T0h2eirApWNpQ+/LEmb1Kzmw9qPRojys7i8zV/HlI
         dK7ot6MILfB+tSQ0ETOK+kKhvOiVYhP+Dzzl2nuq51F/YNScRHjQRiXFD6TXlGeNEPGh
         /Xb8PL6scbEvjNl3ymc1ATp928f01ZJsnVOuykAMSsbQXgm5sc69XDfzl1zNL9/StJAu
         IWnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039310; x=1796644110;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        b=pUCM1ZZQbrXtCEGLeqDL97FXz+WKs75OslDIMjFUOQ3TfKaK1s4tZwWdXQKRe5P0UO
         imeTR01OPKcmB3sNJ8UuLrQZrr44iBg1QbqLgtl0Rhvm+aF0crqewImFNObOLGZlXKfa
         /NaqudISZkys+aG+PoEbCL7Tdl7bm2UadNRYHAzHQzz4Oym3tsLWD14wgwMf2CtpYZRu
         tAAbFm+SWNlg1+rpEa9HqJoEr2r+OxaPVR5IhQY7QNZsWYwwjqqBqOI7+BxWX9PM6M7Y
         /iZKm3B2qYEOFzmhlbqu5dzsKDsWmKVJQ8A74pp2xBj6b5cQkVDOEP2c74JWSjqg8owG
         gR7Q==
X-Forwarded-Encrypted: i=1; AL+hErEeNREsq5VKYMk7ry42hYUHjHa+zt6AO1K4IXVd84Ooz3BqmV28xfvWFwW6W2p/l3LcuGn8So9UwQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xHjunIJeEbuwul2Y925Jpmscq8KylP7kHrYdWkhdUFtmeoSiM
	yn+x4FFTLbN5zGwt0d3MXH3GULXp/MQ0c3MZwAam2Fugy2ph+waEZaKO22triceZr0EkJ7ZqfmN
	BHnQic3Vz/ICMGvz3p0XJPUxKud+VznU=
X-Gm-Gg: AZFdTZejWG58fE7qMAJDTKMKtuU8rWODliLuwFy4bK+m+Stz1GHKQVphne5h0FnryiS
	EOtky2AeN2/9Hg0S61mjIfKfzPcOoqUNbqpfHbkXtfOSPNWs5In8mlrX2qXwqe1BbKKJl6rDf2R
	082DNqKpAoip/ayrcoa0GY3LN59dTG6OKOgs2adjWCq6/k4GAziHBvhlwnbPjnFQv7hpbLKGgf/
	DrS9CBzKMe3/L2bucwZQBAYUQ+K8I7oWOltgqtrbgF1K/G3IEqH3yw9cnJu1OK5R8GZuDgxzr/H
	hsVuAD7g+S8pXscUw4pPMgNAgwfRuQlxxADVVm5qA3E7IWv6sby3aLF0Z/u4Feut0x3Tqgdrafc
	IF4gZncnxiaykO1urLFm5kmA3UuEfSO8FYHVg3Yd05FYizEoYA9CUN19kGvZDsIMivhiW9Okh43
	wU+cQrf6FXdzZqKlYjZ413RSUJpDvTbPD+fCtysd02afQYitP6RCwUJ+47/whgA8W5Mcn8IR4Ry
	ey5e5/yPpGTsDBTqt1LgaxmOpSDjzdTNRFamWY/3gYFOp/9BVEdg2mdbT6/GYBEwsk5Z/TMJ6AM
	2+cvNeU9sWa88p3ANQ==
X-Received: by 2002:a05:6512:1394:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c1bc8722ffmr11832180e87.5.1796039309393; Mon, 30 Nov 2026
 03:48:29 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com> <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
In-Reply-To: <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 12:48:17 +0100
X-Gm-Features: Aa3M54o_04P1HL7ochbPYVpMsqTmcuFR3q59XmrYMV23jp-Sk3rNt0RznUX1BLk
Message-ID: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com> =
wrote:
>
> While teaching the Rust for Linux course,

Without context, people will not know what course it means. Maybe add
the company name?

> integer, so it's not clear what values about i32::MAX would mean.

"above"

> This means that there are two ways of returning a
> negative value to userspace (either Err(err) or Ok(-x)), and that
> userspace cannot distinguish whether the driver did one or the other.

Yeah, I am not thrilled about having two ways that look different but
do the same.

Cheers,
Miguel
