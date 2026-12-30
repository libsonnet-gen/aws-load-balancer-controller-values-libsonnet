{
  // AWS LBC only has 1 main working pod, other pods are just standby the purpose of enable hpa is to survive load induced failure by the calls to the aws-load-balancer-webhook-service since the calls from kube-apiserver are sent round-robin to all replicas, and the failure policy on those webhooks is Fail if the pods become overloaded and do not respond within the timeout that could block the creation of pods, targetgroupbindings or ingresses Please keep in mind that the controller pods have `priorityClassName: system-cluster-critical`, enabling HPA may lead to the eviction of other low-priority pods in the node
  autoscaling: {
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Default: `5`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Default: `1`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    // Default: `80`
    withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } },
  },
  certDiscovery: {
    // empty means all CAs are in scope
    //
    // Default: `""`
    withAllowedCertificateAuthorityARNs(allowedCertificateAuthorityARNs): { certDiscovery+: { allowedCertificateAuthorityARNs: allowedCertificateAuthorityARNs } },
  },
  // Overrideable variables when enableCertManager is set to true
  certManager: {
    // Root CA certificate configuration
    rootCert: {
      // Common name of the root CA certificate. Set to "" to omit it: the root then gets the URI SAN urn:aws-load-balancer-controller:webhook-ca (cert-manager needs a commonName or a SAN), and the subject keeps O=aws-load-balancer-controller.
      //
      // Default: `"ca.webhook.aws-load-balancer-controller"`
      withCommonName(commonName): { certManager+: { rootCert+: { commonName: commonName } } },
      // 5 years
      //
      // Default: `"43800h0m0s"`
      withDuration(duration): { certManager+: { rootCert+: { duration: duration } } },
    },
    // Webhook serving certificate configuration
    //
    // Default: `"8760h0m0s"`
    withDuration(duration): { certManager+: { duration: duration } },
    // Private key settings for both the root CA and the webhook serving certificate. Same shape as cert-manager's Certificate spec.privateKey. Empty uses cert-manager defaults (RSA 2048).
    withPrivateKey(privateKey): { certManager+: { privateKey: privateKey } },
    // Private key settings for both the root CA and the webhook serving certificate. Same shape as cert-manager's Certificate spec.privateKey. Empty uses cert-manager defaults (RSA 2048).
    //
    // **Note:** This function merges passed data with existing values
    withPrivateKeyMixin(privateKey): { certManager+: { privateKey+: privateKey } },
    // 30 days
    //
    // Default: `"720h0m0s"`
    withRenewBefore(renewBefore): { certManager+: { renewBefore: renewBefore } },
    withRevisionHistoryLimit(revisionHistoryLimit): { certManager+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Root CA certificate configuration
    withRootCert(rootCert): { certManager+: { rootCert: rootCert } },
    // Root CA certificate configuration
    //
    // **Note:** This function merges passed data with existing values
    withRootCertMixin(rootCert): { certManager+: { rootCert+: rootCert } },
  },
  // cluster contains configurations specific to the kubernetes cluster
  cluster: {
    // Cluster DNS domain (required for requesting TLS certificates)
    //
    // Default: `"cluster.local"`
    withDnsDomain(dnsDomain): { cluster+: { dnsDomain: dnsDomain } },
  },
  // clusterSecretsPermissions lets you configure RBAC permissions for secret resources Access to secrets resource is required only if you use the OIDC feature, and instead of enabling access to all secrets, we recommend configuring namespaced role/rolebinding. This option is for backwards compatibility only, and will potentially be deprecated in future.
  clusterSecretsPermissions: {
    // allowAllSecrets allows the controller to access all secrets in the cluster. This is to get backwards compatible behavior, but *NOT* recommended for security reasons
    //
    // Default: `false`
    withAllowAllSecrets(allowAllSecrets): { clusterSecretsPermissions+: { allowAllSecrets: allowAllSecrets } },
  },
  // controllerConfig specifies controller configuration
  controllerConfig: {
    // featureGates set of key: value pairs that describe AWS load balance controller features
    withFeatureGates(featureGates): { controllerConfig+: { featureGates: featureGates } },
    // featureGates set of key: value pairs that describe AWS load balance controller features
    //
    // **Note:** This function merges passed data with existing values
    withFeatureGatesMixin(featureGates): { controllerConfig+: { featureGates+: featureGates } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"public.ecr.aws/eks/aws-load-balancer-controller"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"v3.8.0"`
    withTag(tag): { image+: { tag: tag } },
  },
  // ingressClassConfig contains configurations specific to the ingress class
  ingressClassConfig: {
    // Default: `false`
    withDefault(default): { ingressClassConfig+: { default: default } },
  },
  // ingressClassParams specify the IngressCLassParams that enforce settings for a set of Ingresses when using with ingress Controller.
  ingressClassParams: {
    // Default: `true`
    withCreate(create): { ingressClassParams+: { create: create } },
    // The name of ingressClassParams resource will be referred in ingressClass
    withName(name): { ingressClassParams+: { name: name } },
    withSpec(spec): { ingressClassParams+: { spec: spec } },
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { ingressClassParams+: { spec+: spec } },
  },
  // Liveness probe configuration for the controller
  livenessProbe: {
    httpGet: {
      // Default: `"/healthz"`
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      // Default: `61779`
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTP"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `2`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapExternalManagedTags(f): { externalManagedTags: std.map(f, super.externalManagedTags) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  // objectSelector for webhook
  objectSelector: {
    withMatchExpressions(matchExpressions): { objectSelector+: { matchExpressions: matchExpressions } },
    withMatchLabels(matchLabels): { objectSelector+: { matchLabels: matchLabels } },
  },
  // podMutatorWebhookConfig contains configurations specific to the service mutator webhook
  podMutatorWebhookConfig: {
    // whether or not to fail the pod creation if the webhook fails
    //
    // Default: `"Ignore"`
    withFailurePolicy(failurePolicy): { podMutatorWebhookConfig+: { failurePolicy: failurePolicy } },
  },
  podSecurityContext: {
    // Default: `65534`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
  },
  rbac: {
    // Specifies whether rbac resources should be created
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
  },
  // readiness probe configuration for the controller
  readinessProbe: {
    httpGet: {
      // Default: `"/readyz"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `61779`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTP"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `2`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `10`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Default: `10`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  securityContext: {
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
  },
  serviceAccount: {
    // Annotations to add to the service account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations to add to the service account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Automount API credentials for a Service Account.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a service account should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // List of image pull secrets to add to the Service Account.
    withImagePullSecrets(imagePullSecrets): { serviceAccount+: { imagePullSecrets: imagePullSecrets } },
    // The name of the service account to use. If not set and create is true, a name is generated using the fullname template
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    // Labels to add to the service monitor
    withAdditionalLabels(additionalLabels): { serviceMonitor+: { additionalLabels: additionalLabels } },
    // Labels to add to the service monitor
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { serviceMonitor+: { additionalLabels+: additionalLabels } },
    // Specifies whether a service monitor should be created
    //
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Prometheus scrape interval
    //
    // Default: `"1m"`
    withInterval(interval): { serviceMonitor+: { interval: interval } },
    // Metric relabelings to apply to samples before ingestion
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: metricRelabelings } },
    // Namespace to create the service monitor in
    withNamespace(namespace): { serviceMonitor+: { namespace: namespace } },
    // Relabelings to apply to samples before ingestion
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: relabelings } },
    // Prometheus scrape timeout
    withScrapeTimeout(scrapeTimeout): { serviceMonitor+: { scrapeTimeout: scrapeTimeout } },
  },
  // serviceMutatorWebhook contains configurations specific to the service mutator webhook
  serviceMutatorWebhookConfig: {
    // Transforms each element using the function f.
    mapMatchConditions(f): { serviceMutatorWebhookConfig+: { matchConditions: std.map(f, super.matchConditions) } },
    // Transforms each element using the function f.
    mapOperations(f): { serviceMutatorWebhookConfig+: { operations: std.map(f, super.operations) } },
    // limit webhook to only mutate services matching the objectSelector
    objectSelector: {
      // Transforms each element using the function f.
      mapMatchExpressions(f): { serviceMutatorWebhookConfig+: { objectSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } },
      withMatchExpressions(matchExpressions): { serviceMutatorWebhookConfig+: { objectSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
      // **Note:** This function appends passed data to existing values
      withMatchExpressionsMixin(matchExpressions): { serviceMutatorWebhookConfig+: { objectSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } },
      withMatchLabels(matchLabels): { serviceMutatorWebhookConfig+: { objectSelector+: { matchLabels: matchLabels } } },
      // **Note:** This function merges passed data with existing values
      withMatchLabelsMixin(matchLabels): { serviceMutatorWebhookConfig+: { objectSelector+: { matchLabels+: matchLabels } } },
    },
    // whether or not to fail the service creation if the webhook fails
    //
    // Default: `"Fail"`
    withFailurePolicy(failurePolicy): { serviceMutatorWebhookConfig+: { failurePolicy: failurePolicy } },
    withMatchConditions(matchConditions): { serviceMutatorWebhookConfig+: { matchConditions: if std.isArray(v=matchConditions) then matchConditions else [matchConditions] } },
    // **Note:** This function appends passed data to existing values
    withMatchConditionsMixin(matchConditions): { serviceMutatorWebhookConfig+: { matchConditions+: if std.isArray(v=matchConditions) then matchConditions else [matchConditions] } },
    // array of namespace selectors for the service mutator webhook
    withNamespaceSelectors(namespaceSelectors): { serviceMutatorWebhookConfig+: { namespaceSelectors: namespaceSelectors } },
    // limit webhook to only mutate services matching the objectSelector
    withObjectSelector(objectSelector): { serviceMutatorWebhookConfig+: { objectSelector: objectSelector } },
    // limit webhook to only mutate services matching the objectSelector
    //
    // **Note:** This function merges passed data with existing values
    withObjectSelectorMixin(objectSelector): { serviceMutatorWebhookConfig+: { objectSelector+: objectSelector } },
    // which operations trigger the webhook
    withOperations(operations): { serviceMutatorWebhookConfig+: { operations: if std.isArray(v=operations) then operations else [operations] } },
    // which operations trigger the webhook
    //
    // **Note:** This function appends passed data to existing values
    withOperationsMixin(operations): { serviceMutatorWebhookConfig+: { operations+: if std.isArray(v=operations) then operations else [operations] } },
  },
  webhookConfig: {
    // limit ingress validation webhook to only validate ingresses in the namespace matching the object selector.
    ingressValidationNamespaceSelector: {
      withMatchExpressions(matchExpressions): { webhookConfig+: { ingressValidationNamespaceSelector+: { matchExpressions: matchExpressions } } },
      withMatchLabels(matchLabels): { webhookConfig+: { ingressValidationNamespaceSelector+: { matchLabels: matchLabels } } },
    },
    // limit ingress validation webhook to only validate ingresses matching the objectSelector
    ingressValidationObjectSelector: {
      withMatchExpressions(matchExpressions): { webhookConfig+: { ingressValidationObjectSelector+: { matchExpressions: matchExpressions } } },
      withMatchLabels(matchLabels): { webhookConfig+: { ingressValidationObjectSelector+: { matchLabels: matchLabels } } },
    },
    // disableIngressValidation disables the validation of resources of kind Ingress, false by default
    withDisableIngressValidation(disableIngressValidation): { webhookConfig+: { disableIngressValidation: disableIngressValidation } },
    // whether or not to fail the ingress creation if the webhook fails
    //
    // Default: `"Fail"`
    withIngressValdationFailurePolicy(ingressValdationFailurePolicy): { webhookConfig+: { ingressValdationFailurePolicy: ingressValdationFailurePolicy } },
    // limit ingress validation webhook to only validate ingresses in the namespace matching the object selector.
    withIngressValidationNamespaceSelector(ingressValidationNamespaceSelector): { webhookConfig+: { ingressValidationNamespaceSelector: ingressValidationNamespaceSelector } },
    // limit ingress validation webhook to only validate ingresses in the namespace matching the object selector.
    //
    // **Note:** This function merges passed data with existing values
    withIngressValidationNamespaceSelectorMixin(ingressValidationNamespaceSelector): { webhookConfig+: { ingressValidationNamespaceSelector+: ingressValidationNamespaceSelector } },
    // limit ingress validation webhook to only validate ingresses matching the objectSelector
    withIngressValidationObjectSelector(ingressValidationObjectSelector): { webhookConfig+: { ingressValidationObjectSelector: ingressValidationObjectSelector } },
    // limit ingress validation webhook to only validate ingresses matching the objectSelector
    //
    // **Note:** This function merges passed data with existing values
    withIngressValidationObjectSelectorMixin(ingressValidationObjectSelector): { webhookConfig+: { ingressValidationObjectSelector+: ingressValidationObjectSelector } },
  },
  // webhookTLS specifies TLS cert/key for the webhook
  webhookTLS: {
    withCaCert(caCert): { webhookTLS+: { caCert: caCert } },
    withCert(cert): { webhookTLS+: { cert: cert } },
    withKey(key): { webhookTLS+: { key: key } },
  },
  // additionalLabels -- Labels to add to each object of the chart.
  withAdditionalLabels(additionalLabels): { additionalLabels: additionalLabels },
  // additionalLabels -- Labels to add to each object of the chart.
  //
  // **Note:** This function merges passed data with existing values
  withAdditionalLabelsMixin(additionalLabels): { additionalLabels+: additionalLabels },
  // affinity specifies a custom affinity for the controller pods
  withAffinity(affinity): { affinity: affinity },
  // affinity specifies a custom affinity for the controller pods
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Maximum number of concurrently running reconcile loops for ALB gateways (default 3)
  withAlbGatewayMaxConcurrentReconciles(albGatewayMaxConcurrentReconciles): { albGatewayMaxConcurrentReconciles: albGatewayMaxConcurrentReconciles },
  // AWS LBC only has 1 main working pod, other pods are just standby the purpose of enable hpa is to survive load induced failure by the calls to the aws-load-balancer-webhook-service since the calls from kube-apiserver are sent round-robin to all replicas, and the failure policy on those webhooks is Fail if the pods become overloaded and do not respond within the timeout that could block the creation of pods, targetgroupbindings or ingresses Please keep in mind that the controller pods have `priorityClassName: system-cluster-critical`, enabling HPA may lead to the eviction of other low-priority pods in the node
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // AWS LBC only has 1 main working pod, other pods are just standby the purpose of enable hpa is to survive load induced failure by the calls to the aws-load-balancer-webhook-service since the calls from kube-apiserver are sent round-robin to all replicas, and the failure policy on those webhooks is Fail if the pods become overloaded and do not respond within the timeout that could block the creation of pods, targetgroupbindings or ingresses Please keep in mind that the controller pods have `priorityClassName: system-cluster-critical`, enabling HPA may lead to the eviction of other low-priority pods in the node
  //
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  // Custom AWS API Endpoints (serviceID1=URL1,serviceID2=URL2)
  withAwsApiEndpoints(awsApiEndpoints): { awsApiEndpoints: awsApiEndpoints },
  // awsApiThrottle specifies custom AWS API throttle settings (serviceID1:operationRegex1=rate:burst,serviceID2:operationRegex2=rate:burst)
  withAwsApiThrottle(awsApiThrottle): { awsApiThrottle: awsApiThrottle },
  // Maximum retries for AWS APIs (default 10)
  withAwsMaxRetries(awsMaxRetries): { awsMaxRetries: awsMaxRetries },
  // backendSecurityGroup specifies backend security group id (default controller auto create backend security group)
  withBackendSecurityGroup(backendSecurityGroup): { backendSecurityGroup: backendSecurityGroup },
  withCertDiscovery(certDiscovery): { certDiscovery: certDiscovery },
  // **Note:** This function merges passed data with existing values
  withCertDiscoveryMixin(certDiscovery): { certDiscovery+: certDiscovery },
  // see https://kubernetes-sigs.github.io/aws-load-balancer-controller/latest/guide/ingress/certificate_management/
  withCertManagement(certManagement): { certManagement: certManagement },
  // see https://kubernetes-sigs.github.io/aws-load-balancer-controller/latest/guide/ingress/certificate_management/
  //
  // **Note:** This function merges passed data with existing values
  withCertManagementMixin(certManagement): { certManagement+: certManagement },
  // Overrideable variables when enableCertManager is set to true
  withCertManager(certManager): { certManager: certManager },
  // Overrideable variables when enableCertManager is set to true
  //
  // **Note:** This function merges passed data with existing values
  withCertManagerMixin(certManager): { certManager+: certManager },
  // cluster contains configurations specific to the kubernetes cluster
  withCluster(cluster): { cluster: cluster },
  // cluster contains configurations specific to the kubernetes cluster
  //
  // **Note:** This function merges passed data with existing values
  withClusterMixin(cluster): { cluster+: cluster },
  // The name of the Kubernetes cluster. A non-empty value is required
  withClusterName(clusterName): { clusterName: clusterName },
  // clusterSecretsPermissions lets you configure RBAC permissions for secret resources Access to secrets resource is required only if you use the OIDC feature, and instead of enabling access to all secrets, we recommend configuring namespaced role/rolebinding. This option is for backwards compatibility only, and will potentially be deprecated in future.
  withClusterSecretsPermissions(clusterSecretsPermissions): { clusterSecretsPermissions: clusterSecretsPermissions },
  // clusterSecretsPermissions lets you configure RBAC permissions for secret resources Access to secrets resource is required only if you use the OIDC feature, and instead of enabling access to all secrets, we recommend configuring namespaced role/rolebinding. This option is for backwards compatibility only, and will potentially be deprecated in future.
  //
  // **Note:** This function merges passed data with existing values
  withClusterSecretsPermissionsMixin(clusterSecretsPermissions): { clusterSecretsPermissions+: clusterSecretsPermissions },
  // configureDefaultAffinity specifies whether to configure a default affinity for the controller pods to prevent co-location on the same node. This will get ignored if you specify a custom affinity configuration.
  //
  // Default: `true`
  withConfigureDefaultAffinity(configureDefaultAffinity): { configureDefaultAffinity: configureDefaultAffinity },
  // controllerConfig specifies controller configuration
  withControllerConfig(controllerConfig): { controllerConfig: controllerConfig },
  // controllerConfig specifies controller configuration
  //
  // **Note:** This function merges passed data with existing values
  withControllerConfigMixin(controllerConfig): { controllerConfig+: controllerConfig },
  // To use IngressClass resource instead of annotation, before you need to install the IngressClass resource pointing to controller. If specified as true, the IngressClass resource will be created.
  //
  // Default: `true`
  withCreateIngressClassResource(createIngressClassResource): { createIngressClassResource: createIngressClassResource },
  // Default load balancer scheme when not specifying "alb.ingress.kubernetes.io/scheme" or "service.beta.kubernetes.io/aws-load-balancer-scheme" annotations. Possible values are "internal" and "internet-facing" (default "internal")
  withDefaultLoadBalancerScheme(defaultLoadBalancerScheme): { defaultLoadBalancerScheme: defaultLoadBalancerScheme },
  // defaultSSLPolicy specifies the default SSL policy to use for TLS/HTTPS listeners
  withDefaultSSLPolicy(defaultSSLPolicy): { defaultSSLPolicy: defaultSSLPolicy },
  // defaultTags are the tags to apply to all AWS resources managed by this controller
  withDefaultTags(defaultTags): { defaultTags: defaultTags },
  // defaultTags are the tags to apply to all AWS resources managed by this controller
  //
  // **Note:** This function merges passed data with existing values
  withDefaultTagsMixin(defaultTags): { defaultTags+: defaultTags },
  // Default target type. Used as the default value of the "alb.ingress.kubernetes.io/target-type" and "service.beta.kubernetes.io/aws-load-balancer-nlb-target-type" annotations. Possible values are "ip" and "instance" The value "ip" should be used for ENI-based CNIs, such as the Amazon VPC CNI, Calico with encapsulation disabled, or Cilium with masquerading disabled. The value "instance" should be used for overlay-based CNIs, such as Calico in VXLAN or IPIP mode or Cilium with masquerading enabled.
  //
  // Default: `"instance"`
  withDefaultTargetType(defaultTargetType): { defaultTargetType: defaultTargetType },
  // deploymentAnnotations contains annotations for the controller deployment
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // deploymentAnnotations contains annotations for the controller deployment
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  // disableIngressClassAnnotation disables the usage of kubernetes.io/ingress.class annotation, false by default
  withDisableIngressClassAnnotation(disableIngressClassAnnotation): { disableIngressClassAnnotation: disableIngressClassAnnotation },
  // disableIngressGroupNameAnnotation disables the usage of alb.ingress.kubernetes.io/group.name annotation, false by default
  withDisableIngressGroupNameAnnotation(disableIngressGroupNameAnnotation): { disableIngressGroupNameAnnotation: disableIngressGroupNameAnnotation },
  // disableRestrictedSecurityGroupRules specifies whether to disable creating port-range restricted security group rules for traffic
  withDisableRestrictedSecurityGroupRules(disableRestrictedSecurityGroupRules): { disableRestrictedSecurityGroupRules: disableRestrictedSecurityGroupRules },
  // This may need to be used to be changed given certain conditions. For instance, if one uses the cilium CNI with certain settings, one may need to set `hostNetwork: true` and webhooks won't work unless `dnsPolicy` is set to `ClusterFirstWithHostNet`. See https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // enableBackendSecurityGroup enables shared security group for backend traffic (default true)
  withEnableBackendSecurityGroup(enableBackendSecurityGroup): { enableBackendSecurityGroup: enableBackendSecurityGroup },
  // Enable cert-manager
  //
  // Default: `false`
  withEnableCertManager(enableCertManager): { enableCertManager: enableCertManager },
  // enableEndpointSlices enables k8s EndpointSlices for IP targets instead of Endpoints (default true)
  withEnableEndpointSlices(enableEndpointSlices): { enableEndpointSlices: enableEndpointSlices },
  // enableManageBackendSecurityGroupRules enables controller manages security group rules (default false)
  withEnableManageBackendSecurityGroupRules(enableManageBackendSecurityGroupRules): { enableManageBackendSecurityGroupRules: enableManageBackendSecurityGroupRules },
  // If enabled, targetHealth readiness gate will get injected to the pod spec for the matching endpoint pods (default true)
  withEnablePodReadinessGateInject(enablePodReadinessGateInject): { enablePodReadinessGateInject: enablePodReadinessGateInject },
  // enableServiceMutatorWebhook allows you enable the webhook which makes this controller the default for all new services of type LoadBalancer
  //
  // Default: `true`
  withEnableServiceMutatorWebhook(enableServiceMutatorWebhook): { enableServiceMutatorWebhook: enableServiceMutatorWebhook },
  // Enable Shield addon for ALB (default true)
  withEnableShield(enableShield): { enableShield: enableShield },
  // Enable WAF addon for ALB (default true)
  withEnableWaf(enableWaf): { enableWaf: enableWaf },
  // Enable WAF V2 addon for ALB (default true)
  withEnableWafv2(enableWafv2): { enableWafv2: enableWafv2 },
  // Environment variables to set for aws-load-balancer-controller pod. We strongly discourage programming access credentials in the controller environment. You should setup IRSA or comparable solutions like kube2iam, kiam etc instead.
  withEnv(env): { env: env },
  // externalManagedTags is the list of tag keys on AWS resources that will be managed externally
  withExternalManagedTags(externalManagedTags): { externalManagedTags: if std.isArray(v=externalManagedTags) then externalManagedTags else [externalManagedTags] },
  // externalManagedTags is the list of tag keys on AWS resources that will be managed externally
  //
  // **Note:** This function appends passed data to existing values
  withExternalManagedTagsMixin(externalManagedTags): { externalManagedTags+: if std.isArray(v=externalManagedTags) then externalManagedTags else [externalManagedTags] },
  // extraVolumeMounts are the additional volume mounts. This enables setting up IRSA on non-EKS Kubernetes cluster
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: extraVolumeMounts },
  // extraVolumes for the extraVolumeMounts. Useful to mount a projected service account token for example.
  withExtraVolumes(extraVolumes): { extraVolumes: extraVolumes },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Maximum number of concurrently running reconcile loops for GlobalAccelerator objects
  withGlobalAcceleratorMaxConcurrentReconciles(globalAcceleratorMaxConcurrentReconciles): { globalAcceleratorMaxConcurrentReconciles: globalAcceleratorMaxConcurrentReconciles },
  // Maximum duration of exponential backoff for GlobalAccelerator reconcile failures
  withGlobalAcceleratorMaxExponentialBackoffDelay(globalAcceleratorMaxExponentialBackoffDelay): { globalAcceleratorMaxExponentialBackoffDelay: globalAcceleratorMaxExponentialBackoffDelay },
  // Specifies if aws-load-balancer-controller should be started in hostNetwork mode. This is required if using a custom CNI where the managed control plane nodes are unable to initiate network connections to the pods, for example using Calico CNI plugin on EKS. This is not required or recommended if using the Amazon VPC CNI plugin.
  //
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // The ingress class this controller will satisfy. If not specified, controller will match all ingresses without ingress class annotation and ingresses of type alb
  //
  // Default: `"alb"`
  withIngressClass(ingressClass): { ingressClass: ingressClass },
  // ingressClassConfig contains configurations specific to the ingress class
  withIngressClassConfig(ingressClassConfig): { ingressClassConfig: ingressClassConfig },
  // ingressClassConfig contains configurations specific to the ingress class
  //
  // **Note:** This function merges passed data with existing values
  withIngressClassConfigMixin(ingressClassConfig): { ingressClassConfig+: ingressClassConfig },
  // ingressClassParams specify the IngressCLassParams that enforce settings for a set of Ingresses when using with ingress Controller.
  withIngressClassParams(ingressClassParams): { ingressClassParams: ingressClassParams },
  // ingressClassParams specify the IngressCLassParams that enforce settings for a set of Ingresses when using with ingress Controller.
  //
  // **Note:** This function merges passed data with existing values
  withIngressClassParamsMixin(ingressClassParams): { ingressClassParams+: ingressClassParams },
  // Maximum number of concurrently running reconcile loops for ingress (default 3)
  withIngressMaxConcurrentReconciles(ingressMaxConcurrentReconciles): { ingressMaxConcurrentReconciles: ingressMaxConcurrentReconciles },
  // keepTLSSecret specifies whether to reuse existing TLS secret for chart upgrade when cert-manager is not being used
  //
  // Default: `false`
  withKeepTLSSecret(keepTLSSecret): { keepTLSSecret: keepTLSSecret },
  // Interval at which the controller monitors the state of load balancer after creation for stabilization
  withLbStabilizationMonitorInterval(lbStabilizationMonitorInterval): { lbStabilizationMonitorInterval: lbStabilizationMonitorInterval },
  // Liveness probe configuration for the controller
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // Liveness probe configuration for the controller
  //
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Specifies the class of load balancer to use for services. This affects how services are provisioned if type LoadBalancer is used (default service.k8s.aws/nlb)
  withLoadBalancerClass(loadBalancerClass): { loadBalancerClass: loadBalancerClass },
  // Set the controller log level - info(default), debug (default "info")
  withLogLevel(logLevel): { logLevel: logLevel },
  // maxTargetsPerTargetGroup specifies the maximum number of targets that the controller will attempt to add to a given ELB instance
  withMaxTargetsPerTargetGroup(maxTargetsPerTargetGroup): { maxTargetsPerTargetGroup: maxTargetsPerTargetGroup },
  // The address the metric endpoint binds to. (default ":8080")
  //
  // Default: `""`
  withMetricsBindAddr(metricsBindAddr): { metricsBindAddr: metricsBindAddr },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Maximum number of concurrently running reconcile loops for NLB gateways (default 3)
  withNlbGatewayMaxConcurrentReconciles(nlbGatewayMaxConcurrentReconciles): { nlbGatewayMaxConcurrentReconciles: nlbGatewayMaxConcurrentReconciles },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // objectSelector for webhook
  withObjectSelector(objectSelector): { objectSelector: objectSelector },
  // objectSelector for webhook
  //
  // **Note:** This function merges passed data with existing values
  withObjectSelectorMixin(objectSelector): { objectSelector+: objectSelector },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // podDisruptionBudget specifies the disruption budget for the controller pods. Disruption budget will be configured only when the replicaCount is greater than 1
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // podDisruptionBudget specifies the disruption budget for the controller pods. Disruption budget will be configured only when the replicaCount is greater than 1
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // podMutatorWebhookConfig contains configurations specific to the service mutator webhook
  withPodMutatorWebhookConfig(podMutatorWebhookConfig): { podMutatorWebhookConfig: podMutatorWebhookConfig },
  // podMutatorWebhookConfig contains configurations specific to the service mutator webhook
  //
  // **Note:** This function merges passed data with existing values
  withPodMutatorWebhookConfigMixin(podMutatorWebhookConfig): { podMutatorWebhookConfig+: podMutatorWebhookConfig },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // priorityClassName specifies the PriorityClass to indicate the importance of controller pods
  //
  // Default: `"system-cluster-critical"`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  // quicCidEncryptionUsePodIdentity makes the controller use EKS Pod Identity instead of IRSA for QUIC CID encryption key access (default false)
  withQuicCidEncryptionUsePodIdentity(quicCidEncryptionUsePodIdentity): { quicCidEncryptionUsePodIdentity: quicCidEncryptionUsePodIdentity },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // readiness probe configuration for the controller
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // readiness probe configuration for the controller
  //
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // The AWS region for the kubernetes cluster. Set to use KIAM or kube2iam for example.
  withRegion(region): { region: region },
  // Default: `2`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // serviceAnnotations contains annotations to be added to the provisioned webhook service resource
  withServiceAnnotations(serviceAnnotations): { serviceAnnotations: serviceAnnotations },
  // serviceAnnotations contains annotations to be added to the provisioned webhook service resource
  //
  // **Note:** This function merges passed data with existing values
  withServiceAnnotationsMixin(serviceAnnotations): { serviceAnnotations+: serviceAnnotations },
  // Maximum number of concurrently running reconcile loops for service (default 3)
  withServiceMaxConcurrentReconciles(serviceMaxConcurrentReconciles): { serviceMaxConcurrentReconciles: serviceMaxConcurrentReconciles },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  // serviceMutatorWebhook contains configurations specific to the service mutator webhook
  withServiceMutatorWebhookConfig(serviceMutatorWebhookConfig): { serviceMutatorWebhookConfig: serviceMutatorWebhookConfig },
  // serviceMutatorWebhook contains configurations specific to the service mutator webhook
  //
  // **Note:** This function merges passed data with existing values
  withServiceMutatorWebhookConfigMixin(serviceMutatorWebhookConfig): { serviceMutatorWebhookConfig+: serviceMutatorWebhookConfig },
  // serviceTargetENISGTags specifies AWS tags, in addition to the cluster tags, for finding the target ENI SG to which to add inbound rules from NLBs.
  withServiceTargetENISGTags(serviceTargetENISGTags): { serviceTargetENISGTags: serviceTargetENISGTags },
  // Period at which the controller forces the repopulation of its local object stores. (default 10h0m0s)
  withSyncPeriod(syncPeriod): { syncPeriod: syncPeriod },
  // Maximum number of concurrently running reconcile loops for targetGroupBinding
  withTargetgroupbindingMaxConcurrentReconciles(targetgroupbindingMaxConcurrentReconciles): { targetgroupbindingMaxConcurrentReconciles: targetgroupbindingMaxConcurrentReconciles },
  // Maximum duration of exponential backoff for targetGroupBinding reconcile failures
  withTargetgroupbindingMaxExponentialBackoffDelay(targetgroupbindingMaxExponentialBackoffDelay): { targetgroupbindingMaxExponentialBackoffDelay: targetgroupbindingMaxExponentialBackoffDelay },
  // Duration after which TargetGroupBinding will be requeued for reconciliation when it's waiting for AWS resources to update.
  withTargetgroupbindingRequeueDuration(targetgroupbindingRequeueDuration): { targetgroupbindingRequeueDuration: targetgroupbindingRequeueDuration },
  // Time period for the controller pod to do a graceful shutdown
  //
  // Default: `10`
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  // tolerateNonExistentBackendAction permits rules which specify backend actions that don't exist, true by default (When enabled, it will return 503 error if backend action not exist)
  withTolerateNonExistentBackendAction(tolerateNonExistentBackendAction): { tolerateNonExistentBackendAction: tolerateNonExistentBackendAction },
  // tolerateNonExistentBackendService permits rules which specify backend services that don't exist, true by default (When enabled, it will return 503 error if backend service not exist)
  withTolerateNonExistentBackendService(tolerateNonExistentBackendService): { tolerateNonExistentBackendService: tolerateNonExistentBackendService },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // more details here: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // more details here: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  // The VPC ID for the Kubernetes cluster. Set this manually when your pods are unable to use the metadata service to determine this automatically
  withVpcId(vpcId): { vpcId: vpcId },
  // This is alternative to vpcId. Set this when your pods are unable to use the metadata service to determine VPC automatically. All specified tags are used as AND filters for VPC lookup.
  withVpcTags(vpcTags): { vpcTags: vpcTags },
  // This is alternative to vpcId. Set this when your pods are unable to use the metadata service to determine VPC automatically. All specified tags are used as AND filters for VPC lookup.
  //
  // **Note:** This function merges passed data with existing values
  withVpcTagsMixin(vpcTags): { vpcTags+: vpcTags },
  // Namespace the controller watches for updates to Kubernetes objects, If empty, all namespaces are watched.
  withWatchNamespace(watchNamespace): { watchNamespace: watchNamespace },
  // The TCP port the Webhook server binds to. (default 9443)
  withWebhookBindPort(webhookBindPort): { webhookBindPort: webhookBindPort },
  withWebhookConfig(webhookConfig): { webhookConfig: webhookConfig },
  // **Note:** This function merges passed data with existing values
  withWebhookConfigMixin(webhookConfig): { webhookConfig+: webhookConfig },
  // array of namespace selectors for the pod mutator webhook
  withWebhookNamespaceSelectors(webhookNamespaceSelectors): { webhookNamespaceSelectors: webhookNamespaceSelectors },
  // webhookTLS specifies TLS cert/key for the webhook
  withWebhookTLS(webhookTLS): { webhookTLS: webhookTLS },
  // webhookTLS specifies TLS cert/key for the webhook
  //
  // **Note:** This function merges passed data with existing values
  withWebhookTLSMixin(webhookTLS): { webhookTLS+: webhookTLS },
}
