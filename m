Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387013;
	b=P8CENp3JIU+keh0tSNmUMkNArTJLaRkXNfAa2M2Y5+uKE35v/I9KR7Tj5zyL/SK7gI7E
	 N4woK//Yv7WKEyjf+9jld+mgpqKwdNXhQuwk2vKAUsWzGE85vlMmSMIH1ca6Qz1vFUNB2
	 a64qGfVBYrUictvaiKBgSRSqOcVr9HK0o+K6amyTrZWBBoLsC40DVI/YvQbRIDvZMzMxt
	 w9sewy+txzRwu4TMwBPHVfh2+WC0SeJd6GfrDVg2CwJp7MjhGJIuPdb172Enq38C0Ho85
	 XcoMIBrEoBCE0zrvSzlyuNtXDxZFPWQofddifNAXTVE0NQviKunv3a9NFB6xhsDNYjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387013;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=0Omp/p3K+X7cmKEVVucfFFylSfuGJv3Ij1c3+ksHsto=;
	b=edKGzUVFpT/JIYVSOB3aFRtH3MHwf4ID6fSqmVjf71RZmd8A1+x+Iq80Rr1n0By/HS2N
	 yyAuJAReHsfkepj9NeqHzLU+lwN+fiZLUIX263ORRUZBPASL0knA6QUzKoX/AcybogTu6
	 Z2lhddC3gb98r/xnmSNjWmm5pRPC20NI0HkVpO+Gj1nHTKvK3qdRDby/PU3nPDf/DftfB
	 okI6sSrF6XT8bctls3tMF4yXSyRw3CvuT7obNvp7EnLY/fBmb/4vWVjTHNwTElOEfnXcE
	 IE8Au1fQuXC2nhJImN2Lreuzq+55pDsoRwhg7wHsjbQWHZ6JhHfi4XUn6rhXra+zpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPqrP+gx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34DA606A32F
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 12:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPqrP+gx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3648C1F000CE;
	Fri,  4 Dec 2026 12:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387012;
	bh=0Omp/p3K+X7cmKEVVucfFFylSfuGJv3Ij1c3+ksHsto=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=FPqrP+gx8CdKFkUX3igqoRLvF1avO19KkReDM06MBRKt7X88P3qOLHm+HJadDaSfX
	 r+nZBNTCSgoSvoBNYzgfhcMzDb0h9rVRmnJUUhnmFW0EqrW9PKKfCWaPq9PL/upoL4
	 V8/Ps4JMfoMW+Iwf8GjQ96/40pWdUMQpqVC+NP78HgamHOA96jN3o9iY4O/tLdObQT
	 A/gmg7Tat4KZUJc00k9RrjbYdLf8gB2QkxelLPmAezsg7eMoqNBY9DuioaMViRB3Ra
	 191KMZT9QvX8Q2BAjq2J1bk1WQK4WXzyueL3sbP9YKDcIHvx1+T141wOhJbYENw3b2
	 hrPgnJAkLYEQQ==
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
Date: Fri, 04 Dec 2026 13:23:29 +0100
Message-Id: <DNBY1RISPQVS.1K9Q9UXO0PN4K@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: migrate to `kernel::num::casts`
Cc: "Gary Guo" <gary@garyguo.net>, "Gary Guo" <gary@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
 <DNA1TZ0WZKWN.1F08MI3NYYCZA@nvidia.com>
 <DNA9RV0UX5G4.2TDR5PSQM2FPC@garyguo.net>
 <DNBX6Q4QNPBA.YD1QCKC4X80A@nvidia.com>
In-Reply-To: <DNBX6Q4QNPBA.YD1QCKC4X80A@nvidia.com>

On Fri Dec 4, 2026 at 12:42 PM CET, Alexandre Courbot wrote:
> The latter because there is a lot of stuff in-flight at the moment, but
> we can have a LLM take care of that.

Agreed, and in this case the conflicts should be rather insignificant and
straightforward to resolve.

More in general, due to the nature of the project we'll always have a lot o=
f
work in flight, so there will always be some interactions.

Of course it has to be looked at case by case and it can make sense to hold=
 back
a patch that significantly interacts with something that e.g. has been in f=
light
for a while and is close to land, but in general once a patch is ready we s=
hould
try to land it as soon as possible.

Especially when in-flight series need a respin anyway I rather have them re=
solve
a potential conflict than e.g. defer a refactor (especially when they are
motivated by core infrastructure changes) as it helps to reduce overall
maintainance cost.
