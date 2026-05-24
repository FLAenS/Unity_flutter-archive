using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using Cinemachine;
using UnityEditor;

public class Move : MonoBehaviour
{
    public float moveSpeed = 5f;  // 移动速度
    private Vector3 targetPosition; // 目标位置
    private bool isMoving = false;  // 是否正在移动
    RaycastHit hit = new();
    void Start(){
        hit.point = transform.position;
    }
    void SetCubePosition(Dictionary<string,dynamic> ScreenPos){
        Ray ray = Camera.main.ScreenPointToRay(new Vector2(ScreenPos["x"],ScreenPos["y"]));  
        targetPosition = _CaluculatePosition(ray);
    }
    void Update(){
        if (Input.GetMouseButtonDown(0)){
            targetPosition = _CaluculatePosition(Camera.main.ScreenPointToRay(Input.mousePosition));
        }
        if (Vector3.Distance(hit.point, transform.position) > 0.05){
            // 计算移动方向
            Vector3 moveDirection = (targetPosition - transform.position).normalized;
            // 移动角色
            transform.position += moveDirection * moveSpeed * Time.deltaTime;
        }
        else isMoving = false;
    }
    Vector3 _CaluculatePosition(Ray ScreenRay){
        Ray ray = ScreenRay; 
        Physics.Raycast(ray, out hit);
        isMoving = true;
        return hit.point;
    }
}
