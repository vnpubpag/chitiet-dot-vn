<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_02_NTNN_TT89">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        <xsl:variable name="kieuKy_">
           <xsl:value-of select="'K'"/>
       </xsl:variable>
        <div class="header_div">			
            <table class="ttinnnt_table">	
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>			
                
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: Quyết toán hợp đồng số <xsl:value-of select="$tkchinh/Header/soHopDong"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngayHopDong,'dd/mm/yyyy')"/>                     
                    </td> 
				</tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[02]</b> Lần đầu: [X]         <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ]         <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
       
                </tr>
                
            </table>
            <br/>
            <table class="ttinnnt_table">
                <tr>
                    <td colspan="3">
                        <b>[04] Bên Việt Nam khấu trừ và nộp thuế thay</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[05]</b> Mã số thuế nộp thay của Bên Việt Nam: 
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế </b>(nếu có):
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[07]</b> Mã số thuế: 
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số             Ngày:
                        </td>                        
                    </tr>
                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[06] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế </b>(nếu có):
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[07] Mã số thuế: </b>
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <b>[08] </b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
							             Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                        </td>
                        
                    </tr>
		
									
                </xsl:if>
                  
            </table>
        </div>
			
        <div class="giahan_div">	
            <xsl:if test="$ttkthue/TKhaiThue/giaHan">				
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
                    <table class="tb_header">
                        <tr>
                            <td>[X]Gia hạn
                            </td>
                        </tr>
                        <tr>
                            <td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
                            </td>
                        </tr>
                    </table>
                </xsl:if>
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
                    <table class="tb_header">
                        <tr>
                            <td>[]Gia hạn
                            </td>
                        </tr>							
                    </table>
                </xsl:if>
            </xsl:if>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC  ngày 30 tháng 6 năm 2026 của  Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_02_NTNN_TT89">
		<xsl:with-param name="mauTKhai" select="'02/NTNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với Bên Việt Nam khấu trừ và nộp thuế thay cho nhà thầu nước ngoài)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam </i>	</div>
					<table class="tkhai_table">
							<tr class="tkhaiheader">
							    <td rowspan="2">STT</td>
							    <td rowspan="2">Chỉ tiêu</td>
							    <td colspan="3">Kê khai của bên Việt Nam ký hợp đồng</td>
							    <td rowspan="2">Ghi chú</td>
							 </tr>
							 <tr class="tkhaiheader">       
							    <td>Kê khai</td>
							    <td>Quyết toán</td>
							    <td>Chênh lệch</td>
							 </tr>     
							 <tr class="tkhaiheader">
							    <td>(1)</td>
							    <td>(2)</td>
							    <td>(3)</td>
							    <td>(4)</td>
							    <td>(5)=(4)-(3)</td>
							    <td>(6)</td>
							 </tr>     
							 <tr>
							   <td class="align-c">1</td>
							   <td>Giá trị hợp đồng</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/GiaTriHDong/keKhai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/GiaTriHDong/quyetToan)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/GiaTriHDong/chenhLech)"/></td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/GiaTriHDong/ghiChu"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td>Doanh thu tính thuế</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThue/keKhai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThue/quyetToan)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThue/chenhLech)"/></td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/DThuTinhThue/ghiChu"/></td>
							 </tr> 
							 <tr>
							   <td class="align-c">3</td>
							   <td>Doanh thu tính thuế phần việc được trừ của các nhà thầu phụ (nếu có)</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThueNTPhu/keKhai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThueNTPhu/quyetToan)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThueNTPhu/chenhLech)"/></td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/DThuTinhThueNTNN/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">4</td>
							   <td>Doanh thu tính thuế của nhà thầu nước ngoài (4=2-3)</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThueNTNN/keKhai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThueNTNN/quyetToan)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/DThuTinhThueNTNN/chenhLech)"/></td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/DThuTinhThueNTNN/ghiChu"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">5</td>
							   <td>Số thuế phải nộp của nhà thầu nước ngoài (5=5a+5b)</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThuePhaiNopNTNN/keKhai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThuePhaiNopNTNN/quyetToan)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThuePhaiNopNTNN/chenhLech)"/></td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/SoThuePhaiNopNTNN/ghiChu"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">5a</td>
							   <td>Thuế giá trị gia tăng</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/keKhai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/quyetToan)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/chenhLech)"/></td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueGTGTPhaiNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">5b</td>
							   <td>Thuế thu nhập doanh nghiệp</td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNDNPhaiNop/keKhai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNDNPhaiNop/quyetToan)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNDNPhaiNop/chenhLech)"/></td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueTNDNPhaiNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">6</td>
							   <td>Số thuế đã nộp</td>
							   <td rowspan="9"/>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThueDaNop/quyetToan)"/></td>
							   <td rowspan="9"/>
							   <td class="align-l"><xsl:value-of select="$tkchinh/SoThueDaNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">6a</td>
							   <td>Thuế giá trị gia tăng</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTDaNop/quyetToan)"/></td>
							  
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueGTGTDaNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">6b</td>
							   <td>Thuế thu nhập doanh nghiệp</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNDNDaNop/quyetToan)"/></td>
							   
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueTNDNDaNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">7</td>
							   <td>Số thuế còn phải nộp (7=5-6&gt;0=7a+7b)</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThueConPhaiNop/quyetToan)"/></td>
							  
							   <td class="align-l"><xsl:value-of select="$tkchinh/SoThueConPhaiNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">7a</td>
							   <td>Thuế giá trị gia tăng (7a=5a-6a&gt;0)</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTConPNop/quyetToan)"/></td>
							   
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueGTGTConPNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">7b</td>
							   <td>Thuế thu nhập doanh nghiệp (7b=5b-6b&gt;0)</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNDNConPNop/quyetToan)"/></td>
							   
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueTNDNConPNop/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">8</td>
							   <td>Số thuế nộp thừa (8=5-6&lt;0=8a+8b)</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThueNopThua/quyetToan)"/></td>
							   
							   <td class="align-l"><xsl:value-of select="$tkchinh/SoThueNopThua/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">8a</td>
							   <td>Thuế giá trị gia tăng (8a=5a-6a&lt;0)</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTNopThua/quyetToan)"/></td>
							  
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueGTGTNopThua/ghiChu"/></td>
							 </tr>
							 <tr>
							   <td class="align-c">8b</td>
							   <td>Thuế thu nhập doanh nghiệp (8b=5b-6b&lt;0)</td>
							   
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNDNNopThua/quyetToan)"/></td>
							   
							   <td class="align-l"><xsl:value-of select="$tkchinh/ThueTNDNNopThua/ghiChu"/></td>
							 </tr>
					</table>
      </div>	
      </div>
<table style="page-break-inside: avoid;" width="100%">
<tr>
<td>	  
		<xsl:call-template name="tkhaiFooter"/>
	  <div><b><i>Ghi chú:</i></b></div><br/>
	  <div><i>-	Trường hợp có nhiều nhà thầu phụ thì lập bảng kê chi tiết đối với từng nhà thầu phụ.</i></div><br/>
	  <div><i>-	Trường hợp có nhiều Nhà thầu nước ngoài thì lập bảng kê chi tiết đối với từng nhà thầu nước ngoài.</i></div><br/>
	  <div id="sigDiv"/>
</td>
</tr>
</table>	
	</xsl:template>		
</xsl:stylesheet>