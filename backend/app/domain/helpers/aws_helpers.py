# Copyright (c) MLCommons and its affiliates.
# This source code is licensed under the MIT license found in the
# LICENSE file in the root directory of this source tree.

import os
from functools import lru_cache

import boto3


class AWSSessionMixin:
    """Mixin that provides a cached boto3.Session and common AWS client factories.

    Subclasses get:
    - ``session``: lazy boto3.Session created once per instance
    - ``get_aws_client(service, config=None)``: create a client from the cached session
    - ``get_aws_resource(service)``: create a resource from the cached session
    - Lazy properties for all AWS services: ``s3``, ``ec2``, ``iam``, ``ecs``,
      ``lamda_``, ``api_gateway``, ``ecr``, ``sqs``, ``cloud_watch``

    When ``AWS_ENDPOINT_URL`` is set (e.g. ``http://localstack:4566``), all clients and
    resources are routed to that endpoint instead of AWS.
    """

    def __init__(self):
        self._session = None
        self._s3 = None
        self._ec2 = None
        self._iam = None
        self._ecs = None
        self._lamda_ = None
        self._api_gateway = None
        self._ecr = None
        self._sqs = None
        self._cloud_watch = None

    @property
    def session(self) -> boto3.Session:
        if self._session is None:
            self._session = boto3.Session(
                aws_access_key_id=os.getenv("AWS_ACCESS_KEY_ID"),
                aws_secret_access_key=os.getenv("AWS_SECRET_ACCESS_KEY"),
                region_name=os.getenv("AWS_REGION"),
            )
        return self._session

    def get_aws_client(self, service: str, config=None):
        kwargs = {}
        if config is not None:
            kwargs["config"] = config
        endpoint_url = os.getenv("AWS_ENDPOINT_URL")
        if endpoint_url:
            kwargs["endpoint_url"] = endpoint_url
        return self.session.client(service, **kwargs)

    def get_aws_resource(self, service: str):
        kwargs = {}
        endpoint_url = os.getenv("AWS_ENDPOINT_URL")
        if endpoint_url:
            kwargs["endpoint_url"] = endpoint_url
        return self.session.resource(service, **kwargs)

    @property
    def s3(self):
        if self._s3 is None:
            self._s3 = self.get_aws_client("s3")
        return self._s3

    @property
    def ec2(self):
        if self._ec2 is None:
            self._ec2 = self.get_aws_resource("ec2")
        return self._ec2

    @property
    def iam(self):
        if self._iam is None:
            self._iam = self.get_aws_client("iam")
        return self._iam

    @property
    def ecs(self):
        if self._ecs is None:
            self._ecs = self.get_aws_client("ecs")
        return self._ecs

    @property
    def lamda_(self):
        if self._lamda_ is None:
            self._lamda_ = self.get_aws_client("lambda")
        return self._lamda_

    @property
    def api_gateway(self):
        if self._api_gateway is None:
            self._api_gateway = self.get_aws_client("apigateway")
        return self._api_gateway

    @property
    def ecr(self):
        if self._ecr is None:
            self._ecr = self.get_aws_client("ecr")
        return self._ecr

    @property
    def sqs(self):
        if self._sqs is None:
            self._sqs = self.get_aws_client("sqs")
        return self._sqs

    @property
    def cloud_watch(self):
        if self._cloud_watch is None:
            self._cloud_watch = self.get_aws_client("cloudwatch")
        return self._cloud_watch


@lru_cache(maxsize=None)
def get_s3_bucket() -> str:
    return os.getenv("AWS_S3_BUCKET")


@lru_cache(maxsize=None)
def get_dataperf_bucket() -> str:
    return os.getenv("AWS_S3_DATAPERF_BUCKET")
