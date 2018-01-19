@/*
    选择查询条件标签的参数说明:

    name : 查询条件的名称
    id : 查询内容的input框id
@*/
<div class="input-group">
    <div class="input-group-btn">
        <button data-toggle="dropdown" class="btn btn-white dropdown-toggle" type="button">
            ${name}
        </button>
    </div>
    <select class="form-control" id="${id}">
        <option value="0">全部</option>
        @for(item in constant.findInDict(name)){
          <option value="${item.num}">${item.name}</option>
        @}
    </select>
</div>