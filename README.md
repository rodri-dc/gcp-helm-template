# Helm usage process

How to use helm commands, the helm script, and the importance of the values yaml files.

***Important:*** make sure to use the helm bash scripts. If you choose to run your commands manually, heres an example
```helm
helm install backend . -f values.yaml -f values-backend-demo.yaml -n test
```

## Repo tree structure

```tree
kubernetes/
├── backend
│   ├── Chart.yaml
│   ├── templates
│   │   └── service.yaml
│   ├── values-backend-demo.yaml
│   ├── values-backend-dev.yaml
│   ├── values-backend-prod.yaml
│   └── values.yaml
── libraries
│   ├── persistentvolumeclaim
│   │   ├── Chart.yaml
│   │   └── templates
│   │       └── _pvc.yaml
│   └── service
│       ├── Chart.yaml
│       └── templates
│           └── _service.yaml
```

### Chart
    is a package that contains all the necessary resources and configurations required to deploy an application or service on a Kubernetes cluster
### Templates
    are a core component of Helm charts, enabling the dynamic generation of Kubernetes manifest files
### Values
    enabling the customization and parameterization of Kubernetes deployments. They serve as variables that allow users to override default settings defined in a chart's values.yaml
### Libraries
    defines chart primitives or definitions which can be shared by Helm templates in other charts. This allows us to share snippets of code that can be re-used across charts, avoiding repetition and keeping charts DRY


## 🚀 Helm Commands

#### Helm install
```helm
helm install <name> <path-of-Chart.yaml> -f <values.yaml>
```
```helm
helm install backend . -f values.yaml 
```
***Important***: You can use multiple values files. Only consider that helm takes the value of the last values yaml you use.

> helm install backend . -f values.yaml -f values-backend-demo.yaml

#### Helm upgrade
```helm
helm upgrade <name> <path-of-Chart.yaml> -f <values.yaml>
```
```helm
helm upgrade backend . -f values.yaml
```

#### Helm delete
```helm
helm delete <name> 
```
```helm
helm delete backend
```
#### Helm dependency
```helm
helm dependency build
```
***Important***: To build a dependency, you need to be inside the directory that has the dependency configured inside the Chart.yaml file

#### For more information [helm cli commands](https://helm.sh/docs/helm/)


## 📖 Library & Value Files
### Important Values
```helm
gw:
 enabled: false

selector:
 enabled: false

service:
 lbenabled: false
```
Each helm template that has a dependency with the service library, will need to have this values placed in there values.yaml file
Definiton of each: 
- gw = if set to true, it will create a gateway type service
- selector = if set to true, it will add a selector to the service with the pod name
    - for the meantime, this is only for the statefulset deployment
- lbenabled = if set to true, this will create a loadbalancer type service

Only files that needs to be edit, are the ones that have the API and environment naming convention
- e.g: values-backend-demo.yaml

***Only edit the values.yaml file if you understand how the template is construct***


## 🏗️ How-to bash script
The following will explain how to use the helm-process.bash and helm-dependency.bash script

## helm-process.bash
    execute script and it will prompt you:
      - name of your file
      - environment
      - namespace
      - command

#### Name of your file
    name of the directory/files you want helm to install

#### Environment
    to which environment you want helm to deploy too

#### Namespace
    the namespace scope for helm to administrate

***Important:*** this namespace does NOT affect the kubernetes namespace, is ONLY for helm

#### Command
      it will prompt install, upgrade or delete

## helm-dependency.bash
This command only needs to be executed if you need to build a dependency for a specific helm template

The following directories have dependencies:
  - backend
  - frontend
  - mongodb
  - redis 

Execute script and it will prompt a question for the name of your directory. 


## 🤝 Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📄 License

This project is proprietary and confidential. All rights reserved.
