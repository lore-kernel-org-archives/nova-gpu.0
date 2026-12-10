Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928366;
	b=clrZYrLeMilpZ6v2BXBa+XkqtyOo0Iph+P2TsmLlltjExmktGVZCG6e7qJ9J2iO6MSjS
	 syGKkkWzMGHbdXEfsWV3Fj1yhUJ9ykVsP85HDIQr5zySbr+Ktk/CAsTauIZOoNaNCHU96
	 8DR/rowyOBE3Oj6c34ZPwD7O2QK9U+q9lygvEUmPl8yy6DBpnj+oH7eZUboVzBYHTkaAy
	 HzlG0tYRbpv3/QeeKm2z+wY68UynLGYfrSXWpyB3j5GCloEukpp+ZDwxz0ktxHSb4zdHT
	 dkQ31xZuvVMYeLnHi1m8lqOVjDQNie+i77EortFtRwke+x4qix9kfzTD5N4sINADlmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
	b=riJzGpl8AQnVHiRlwX4fY3x2za+exmK3DsoviDWhr73UdmXxxiVw7VSjUwV67wvklLf3
	 j+ppCcBBXYp0E+owGwhDNz0QOLApyERFUjrkxQQB3WBAvjdOIOsS1I2gP/pWFhxn0H7mG
	 XYuMokoy26e9gDeI2P7WMZMP2Ko3CCFWgcvQiDjKcs5NquoG+dJdc1m9cok2p5SJhYFwp
	 fYKWAFQW2c/geOJO/mw+8O3i542khFMgr/8KGkIM5RBqTy3CBMjBOBfNkCoX5rPa9fDA8
	 E0TSPDtVUmrVXCwq4OYHTnx5BteoY42sZoRA9IQUaoo8FSmcvaEGvz3vjdvqwrmeX2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tkl0WIL1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF07606A31D
	for <nova-gpu@lists.linux.dev>; Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tkl0WIL1
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b02cd1853cso134981fa.2
        for <nova-gpu@lists.linux.dev>; Thu, 10 Dec 2026 10:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796928364; cv=none;
        d=google.com; s=arc-20260327;
        b=gKOXRpeApPEtBWTjzu1mLa+ME+YDAdgRFQK9JcgmkoDv44uwq1yRuAemNU8bQMA5Yf
         PgsnceWk3B2gATl7wiM7igTtwSI68mKaM0p00hxYbbA2I5pzUdN1vU/Rk5BAlPKKUQez
         veC+snDkiZNcAISEDWBdmasfm6ziktdXFTgsO3SG5SwcE039FrfAFDptfMwMNPzSbb5x
         mOSmBp7g4Qfj7qqIhMWgiifZy5eTKL7li4d+vUrNsmbNcRG9DULfeYzEC0f4CVe8GnGl
         QkPabqY9OCz8+kGejcebG+f22Llf3JpRQdkpoMxcNIKl9lFrFgzn2yzeBuII1fmY66HA
         AhEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        fh=2jThlFCxGLHD55wPoPjjipNKoCnpFhl/0m0rb19ATyk=;
        b=mPUFI6bghkqzyivfeHdz5VdSjhnKzYL9elKmweoHK31DcCUE1PJcBH6PHKgxrGEvtq
         SbSHR96HZ4w/RXH0Vzo3peO9I+D/kCTT4T9ORp7WTvjaMVfObxVzORdwdzfcdQI/h/v1
         ffn0+fpu1Ys0ohlzmgTJyG5mN+HHwu9fZsc3Gq488o8lXfxoTMmXPJEwbTbtOnKzf54J
         VV+/xFJ5L7xSmG0nVVXduSjR/4/BsJkYoTGoBCTX6ke3jKw7N7b15sulUe56cIcJEsK4
         Wbt/Tdv5Qq0WurMQM0tEEw29ZtSoUMN4/X8aMXE1oZnky40E6C0y9IHmcmD33bHe5Tyb
         mgdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928364; x=1797533164; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=Tkl0WIL1YDEOfLhd1YJm5uLJyP9IBt+emXyKQxsw0/ysHT6FsdLwr7JA58Xa8HhJ0i
         DT7avmTJCinxKNFkpgM1RpP7gV5QG1xrUd/g4hwwNfMnD4JsP4unkks40X9pCrfckPpH
         5CpW3ulJr3OWqnzyIkdeUv5opH06yNCew/eB3a5eR+pupYWhcE0RpJjDxWJrKUHM+feO
         cH27I3XP5keNHhu4YA2kE6OdJkJ56pl8QTHv/vWThdYEgnQiaF3954h3vsXJ5rljPEno
         JGmSf2ecgzuoMiFF+j+OqAzoTc8kdhsTDkEDkT6YVfVy+D+25vHMW95EoZ0K4Q220123
         USSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928364; x=1797533164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
        b=MZ6KzgPrtSR96HAwWTunRbWseu8ENMm2e0jUMhbRnMNBWuXiVtHngEJeiNnqooUXJb
         oxMmuOHHfFaZWsSwbUe3Pi51ADWXs4dGGD9sWRtvNh0M9vghbn2WTfRC1LlUNysqKeey
         JEigUxA+hSIsCIJCi3wIo4kDsRWgB1mE2z0Z8Rc92gotK1xxXaF5HMsvxM5Sh7HcUrg8
         7k3/hyi2JWCf9zOfux6UganUxhr0kZZhvS6Rg3APnK1YNWTcG0i++E5w6aV7PC69hd1X
         tcZroxfTlqmCU/8M8UEGPrnqJgdx7sXRzasW9CuzGwKgf6H4+ntJVbr6CSEgsvcOU1wI
         MJUA==
X-Forwarded-Encrypted: i=1; AL+hErHg3YppC6mLzwP+YTRwIWQMTRYmEI+/C03zQAvNe3IMRl3xpQjMff5xwwd8WAhOXwOAEPYDOHC98Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGV8QV0m5/dGnSSSoak7XEtwPJcVS0xmpKesP6tNewes6r/z2m/
	9GJne6pSIcpVsACF7gzGoXjaf+dcMOQo6gXn1iceMgjpKnFrmfDhUCfzKzaj3DZv9qBQGAO+i8t
	mSWQ8v2D0IuqgfukNsvZcirZHUY7CSlk=
X-Gm-Gg: AZFdTZeAUIaOxdSRssvcOIBEuO2YiEQ0YUG1Wz3I85+3+/rsOAKTl6tlRTP8YnU2XVW
	+zE62RmUQNHfW5evlubjNxEQo3ZgyLoKwMd088RD1ImAH1EEd9HekWawwuPvYzDxnmF+9nmSsry
	YPAOtSZjqdmOlsv20M6MAWwi0ZL/vxLURu5oJaOc2ZjQe7V2/V6AM+vbNy8lIjU1p5gbIycvBEz
	kHAPgnh9gqAHpNovfEHgXMWiAjoCnMY3lNjO3q5HYnmWuWo3DYE5NQdi/5jWvH7beQTT6xIIvq8
	oey/ykO4Wf4tE6Au6iijwghjf83rUao7Qg6NTNFnBJ3sOkrTWMJ+FPmOjBCztl07cmHN4yKo+co
	AI9FSSdSnD10iOLMP2gzp6b0SzswCbd9Be0GJJaCUoMNeJxvI8OstIiCsYKBrrltTY0QCLOadtV
	nOOAHuQoJ2XzggklsmEIzEaKgT7mTci3G2BpQ6FNoXKGvI3yj+l1jbPEz4Ei/ek49kE1F2AI7GV
	7sH2x3tMZzcmwOObo7mZjAuMXyIfWHR8Xvi5XsP6aFfhlYfsxquZh9WHQDZX77gzzZV8TsnR7Tm
	KtHz8v9EuXdnVvfLQmM=
X-Received: by 2002:a05:6512:3b8e:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c5053f26c8mr52998e87.0.1796928363753; Thu, 10 Dec 2026
 10:46:03 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210154611.2648364-1-xinmengs@nvidia.com> <20261210154611.2648364-2-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-2-xinmengs@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 19:45:50 +0100
X-Gm-Features: Aa3M54qYQaq2gP2n-WcIzAl5VspcRjUbmP50TBPONy0ijr34lCF2lHLHply2TY4
Message-ID: <CANiq72=pQOHrTYdXFPA7DE57LJiTUL_wd=-uL9vx9_pE8ASVKw@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer traversal
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
	linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
	yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
	airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
	boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, 
	smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, 
	aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
	linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com, 
	boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
	dri-devel@lists.freedesktop.org, peter@colberg.org, 
	"Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Simon Song <xinmengs@nvidia.com> wr=
ote:
>
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Since they are public now, extending the documentation a bit could be
useful here, i.e. for which cases one would use them (and/or an
example) and what to look out.

But that can be added later:

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
