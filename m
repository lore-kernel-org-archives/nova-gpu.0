Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336834;
	b=rRkU54NTIMExPnGpvzteQDMC4lFNPCiPXaqKs8MYW+ivnxjjDF6WIySTp67YjaBratjx
	 O8JC3qRGdb93xd4fDexOXM2fc7EzdgMYkpFjd8EfTTWx13s8YD6SOso02v0MsuErafHvd
	 rIgEG7vE01HuynF3iHetBBhuKX4s7MvoJBWS3mwyUqoHZ9CfClu68heQuEQ1kpp+qqtYl
	 2KiGRfyCYVEqA4Z+h57tUwe59OSTOT84oGpQuMLdKIQ7A1kK4A1CwBNQGXrtOphQ2o2o4
	 EnSCTSlgPoYAyOdv9JsNp/mKRVI9Zo8elqyVKuC1c7AYBa/ocTNdyr3HTK9Fya5nFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336834;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=h/VQmzCfeX5If+uPHev2zEBcrAknq8ly3HgoYXdS5TA=;
	b=BKhYcMrJ+Q5jV4Uo7oUHipW0CKOr+SWeepr8zF2cX4FzOM7HenhVl7dcnUERjAn+s06w
	 cop42jKiaR9oAWgV8dQ0d3UayeA/WyNo8wTnYg8Bs+2dYkyAbUpL/m81H5JU0SHsn9mwN
	 e5833qf56Z1e1wt32fMC4AUyRo1r5Uttc1083JiL+BKfJoD9RhbO5Z6NmxB6wlQQW7phf
	 p7CIa7nu2XaECmVgx8bk3ByhgNm7CtwBfHMdQ1YutHffJL5/Bid6AZAv/3VnZ7pL5y9tR
	 cWMpMtmsr++Uj/XOp+JLdwXay+JjRFP0mVOFF6M44tIBEs+Ymo3duH03FR36p7GVzZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUHuqNQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C86D606A31D;
	Tue, 15 Dec 2026 12:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUHuqNQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED4B1F00936;
	Tue, 15 Dec 2026 12:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336834;
	bh=h/VQmzCfeX5If+uPHev2zEBcrAknq8ly3HgoYXdS5TA=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=NUHuqNQNbExX9weESLZnyAffXKexT2lXWrFeKq2xF3Bo09G8JOY0llAoSYHyZgCSf
	 rEA6i541XKC229ksYpFY9D7INxi83S8gsgHXDlzsF5JK9gq4Ltp90DAgav2voL1iTD
	 4fEfMD1PLWNonN4AogAHUXYREtcdNHzJ7U0AxH2biXYjmjsrJq/esTjT58EeE9ReXL
	 mJd4EeOBALGc+w4foZbcqHiyw5eAYbXaLGQGV+XTccT44+gs6nZ6XOFUi+tMU2QCbx
	 7/J8Nr/mcTUVLbOw7N/8bLLV4OUHut0OpOokM/eI9003vAVFLkdkLbC+OtY5BnY5O9
	 9W9eq3vZnwtaw==
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:13:50 +0100
Message-Id: <DNLAQD6AMXE2.16OSRQU8VJKS5@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: resolve PCI resource index for all GPU
 BARs
Cc: "Eliot Courtney" <ecourtney@nvidia.com>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com>
 <DNLAEA4WVGBP.1JS344S1R71BX@nvidia.com>
In-Reply-To: <DNLAEA4WVGBP.1JS344S1R71BX@nvidia.com>

On Tue Dec 15, 2026 at 12:58 PM CET, Alexandre Courbot wrote:
> I think we can also consider having it at the PCI device layer, if
> that's possible at all.

I had this thought too when I first looked at this patch.  But this actuall=
y is
as common of a problem as one might think, and introducing different meanin=
gs of
what a bar index is may just lead to more confusion for most users. So, I'd=
 keep
this to nova-core for now.
