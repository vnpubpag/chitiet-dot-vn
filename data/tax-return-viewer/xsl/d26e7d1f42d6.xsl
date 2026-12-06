<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-02-ĐK-NPT-TNCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[01]</b> Lần đầu: [X] <b>[02] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[01]</b> Lần đầu: [ ] <b>[02] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[03] Họ và tên cá nhân có thu nhập:</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3"><b>[04]  </b>Mã số thuế:<xsl:value-of select="$ttkthue/NNT/mst"/></td>
				</tr>
				<tr>
					<td><b>[05] </b>  Địa chỉ cá nhân nhận thông báo mã số NPT: <xsl:value-of select="$tkchinh/Header/ct05"/></td>
				</tr>
				<tr>
					<td><b>[06]</b> Nơi đăng ký giảm trừ người phụ thuộc (Tổ chức, cá nhân trả thu nhập/cơ quan quản lý): <xsl:value-of select="$tkchinh/Header/ct06"/></td>
					</tr>
					<tr>
					<td><b>[07]</b> Mã số thuế của tổ chức, cá nhân trả thu nhập: <xsl:value-of select="$tkchinh/Header/ct07"/></td>
				</tr>
				
					</table>
						</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-02-ĐK-NPT-TNCN">
		<xsl:with-param name="mauTKhai" select="'02/ĐK-NPT-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 92/2015/TT-BTC ngày 15/6/2015 của Bộ Tài chính)'"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            
                   	 
							 
						
                      <table class="tkhai_table">
  <tr>
    <td colspan="13"><b>I.Người phụ thuộc đã có MST/CMND/Hộ chiếu</b></td>
  </tr>

  <tr>
    <td class="align-c"><b>STT</b></td>
    <td class="align-c"><b>Họ Và tên</b></td>
    <td class="align-c"><b>Ngày sinh</b></td>
    <td class="align-c" colspan="2"><b>Mã số thuế</b></td>
    <td class="align-c" colspan="2"><b>Quốc tịch</b></td>
    <td class="align-c" colspan="2"><b>Số CMND/Hộ chiếu</b></td>
    <td class="align-c" colspan="2"><b>Quan hệ với người nộp thuế</b></td>
    <td class="align-c"><b>Thời điểm bắt đầu tính giảm trừ (tháng/năm)</b></td>
    <td class="align-c"><b>Thời điểm kết thúc tính giảm trừ (tháng/năm)</b></td>
  </tr>
  	<tr>
	<td class="align-c"><b>[08]</b></td>
    <td class="align-c"><b>[09]</b></td>
    <td class="align-c"><b>[10]</b></td>
    <td class="align-c" colspan="2"><b>[11]</b></td>
    <td class="align-c" colspan="2"><b>[12]</b></td>
    <td class="align-c" colspan="2"><b>[13]</b></td>
    <td class="align-c" colspan="2"><b>[14]</b></td>
    <td class="align-c"><b>[15]</b></td>
    <td class="align-c"><b>[16]</b></td>
    </tr>
              <xsl:for-each select="$tkchinh/NPTCoCMND_MST/CTiet">
	                <xsl:variable name="currentRows" select="position()"/>
	<tr>
	<td class="align-c"><xsl:value-of select="$currentRows"/></td>
   <td><xsl:value-of select="ct09"/></td>
      <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct10, 'dd/mm/yyyy')"/></td>
      <td class="align-c" colspan="2"><xsl:value-of select="ct11"/></td>
      <td colspan="2"><xsl:value-of select="ct12_ten"/></td>
      <td colspan="2"><xsl:value-of select="ct13"/></td>
      <td colspan="2"><xsl:value-of select="ct14_ten"/></td>
      <td class="align-c"><xsl:value-of select="ct15"/></td>
      <td class="align-c"><xsl:value-of select="ct16"/></td>
    </tr>
    	</xsl:for-each>
      <tr>
    <td colspan="13"><b>II. Người phụ thuộc chưa có MST/CMND/Hộ chiếu</b></td>
  </tr>
  <tr>
    <td rowspan="3" class="align-c"><b>STT</b></td>
    <td rowspan="3" align="c"><b>Họ và tên</b></td>
    <td colspan="7" class="align-c"><b>Thông tin trên giấy khai sinh</b></td>
    <td rowspan="3" class="align-c"><b>Quốc tịch</b></td>
    <td rowspan="3" class="align-c"><b>Quan hệ với người nộp thuế</b></td>
    <td rowspan="3" class="align-c"><b>Thời điểm bắt đầu tính giảm trừ (tháng/năm)</b></td>
    <td rowspan="3" class="align-c"><b>Thời điểm kết thúc tính giảm trừ(tháng/năm)</b></td>
  </tr>
  <tr>
    <td rowspan="2" class="align-c"><b>Ngày sinh</b></td>
    <td rowspan="2" class="align-c"><b>Số</b></td>
    <td rowspan="2" class="align-c"><b>Quyển số</b></td>
    <td colspan="4" class="align-c"><b>Nơi đăng ký</b></td>
  </tr>
  <tr>
    <td class="align-c"><b>Quốc gia</b></td>
    <td class="align-c"><b>Tỉnh/ Thành phố</b></td>
    <td class="align-c"><b>Quận/ Huyện</b></td>
    <td class="align-c"><b>Phường/ Xã</b></td>
  </tr>
  <tr>
    <td class="align-c"><b>[17]</b></td>
    <td class="align-c"><b>[18]</b></td>
    <td class="align-c"><b>[19]</b></td>    
    <td class="align-c"><b>[20]</b></td>
    <td class="align-c"><b>[21]</b></td>   
    <td class="align-c"><b>[22]</b></td>   
    <td class="align-c"><b>[23]</b></td> 
    <td class="align-c"><b>[24]</b></td>   
    <td class="align-c"><b>[25]</b></td>  
    <td class="align-c"><b>[26]</b></td>
    <td class="align-c"><b>[27]</b></td>
    <td class="align-c"><b>[28]</b></td>   
    <td class="align-c"><b>[29]</b></td>
  </tr>
    <xsl:for-each select="$tkchinh/NPTChuaCoCMND_MST/CTiet">
	<xsl:variable name="currentRows" select="position()"/>
	<tr>
	<td class="align-c"><xsl:value-of select="$currentRows"/></td>
       <td><xsl:value-of select="ct18"/></td>
       <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct19,  'dd/mm/yyyy')"/></td>
      <td class="align-c"><xsl:value-of select="ct20"/></td>
     <td class="align-c"><xsl:value-of select="ct21"/></td>
      <td class="align-c"><xsl:value-of select="ct22_ten"/></td>
      <td><xsl:value-of select="ct23_ten"/></td>
     <td><xsl:value-of select="ct24_ten"/></td>
      <td><xsl:value-of select="ct25_ten"/></td>
      <td><xsl:value-of select="ct26_ten"/></td>
      <td><xsl:value-of select="ct27_ten"/></td>
      <td class="align-c"><xsl:value-of select="ct28 "/></td>
      <td class="align-c"><xsl:value-of select="ct29"/></td>
  </tr>
  	</xsl:for-each>
 
</table>
					    <div><i>(MST: Mã số thuế; CMND: Chứng minh nhân dân)</i></div>
                      			
		</div>	
		</div>		
	<xsl:call-template name="tkhaiFooter"/>
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>