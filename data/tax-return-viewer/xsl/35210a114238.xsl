<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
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
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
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
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeaderTKhai_TNCN_03KK">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
       
	
        <div class="header_div">			
            <table class="tb_header">						
                <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
                </tr>
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[05] Mã số thuế: </b>
                                    <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                                </td>
                                <td colspan="2">
                                    <b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                                </td>
                                <td>
                                    <b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                                </td>
                                <td>
                                    <b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <br/>
                                    <b>[12] Tên tổ chức khai thay (nếu  có): </b>
                                    <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct12"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[13] Mã số thuế: </b>
                                    <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct13"/>
                                </td>
                            </tr>
                            <tr colspan="3">
                                <td>
                                    <b>[14]</b> Địa chỉ: <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct14"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[15]</b> Quận/Huyện: <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct15"/>
                                </td>
                                <td colspan="2">
                                    <b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct16"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[17]</b> Điện thoại: <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct17"/>
                                </td>
                                <td>
                                    <b>[18]</b> Fax: <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct18"/>
                                </td>
                                <td>
                                    <b>[19]</b> E-mail: <xsl:value-of select="$tkchinh/ToChucKhaiThay/ct19"/>
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">
                                <tr>
                                    <td>
                                        <b>[20] </b> Tên đại lý thuế (nếu có):  <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[21] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[22]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[23]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[24] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[25]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[26]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[27]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[28] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">	
                                <tr>
                                    <td>
                                        <b>[20] </b> Tên đại lý thuế (nếu có):  </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[21] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[22]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[23]</b> Quận/Huyện: 
                                    </td>
                                    <td colspan="2">
                                        <b>[24] </b>Tỉnh/Thành phố: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[25]</b> Điện thoại:
                                    </td>
                                    <td>
                                        <b>[26]</b> Fax: 
                                    </td>
                                    <td>
                                        <b>[27]</b> E-mail: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[28] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
                                    <td colspan="2"> Ngày: 
                                    </td>
                                </tr>
                            </xsl:if>
                        </table>
                    </td>
                </tr>
						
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>	
		 <xsl:call-template name="tkhaiHeaderTKhai_TNCN_03KK">
		<xsl:with-param name="mauTKhai" select="'03/KK-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Dành cho tổ chức, cá nhân trả thu nhập khấu trừ thuế đối với thu nhập từ đầu tư vốn, từ chuyển nhượng chứng khoán, từ bản quyền, từ nhượng quyền thương mại, từ trúng thưởng của cá nhân cư trú và cá nhân không cư trú; từ kinh doanh của cá nhân không cư trú; Tổ chức, cá nhân nhận chuyển nhượng vốn của cá nhân không cư trú )'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
			<div class="donvitien">
					<i>Đơn vị tiền: Đồng Việt Nam</i>
				</div>
			<tr>
				<td>
					<table class="tkhai_table">
						      <colgroup>
							   <col width="30px"/>
							   <col width="700px"/>
							   <col width="50px"/>
							   <col width="120px"/>
							 </colgroup>
							 <tr class="tkhaiheader">
							   <td class="align-c">
								 <b>STT</b>
							   </td>
							   <td class="align-c" colspan="2">
								 <b>Chỉ tiêu</b>
							   </td>
							   <td class="align-c">
								 <b>Số tiền </b>
							   </td>
							 </tr>
							 <tr class="tkhaiheader">
							   <td class="align-c">
								 (1)
							   </td>
							   <td class="align-c" colspan="2">
								 (2)
							   </td>
							   <td class="align-c">
								 (3)
							   </td>
							 </tr>
							 <tr>
							   <td class="align-c"><b>I</b></td>       <td colspan="3"><b>Thu nhập từ đầu tư vốn</b></td>     </tr>
							  <tr>
							   <td class="align-c">1</td>
							   <td>Tổng thu nhập tính thuế</td>
							   <td class="align-c"><b>[29]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuDauTuVon/ct29)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td>Tổng số thuế thu nhập cá nhân (TNCN) đã khấu trừ </td>
							   <td class="align-c"><b>[30]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuDauTuVon/ct30)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>II</b></td>       <td colspan="3"><b>Thu nhập từ chuyển nhượng chứng khoán</b></td>     </tr>
							  <tr>
							   <td class="align-c">1</td>
							   <td>Tổng giá trị chuyển nhượng chứng khoán</td>
							   <td class="align-c"><b>[31]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuCNhuongCKhoan/ct31)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td>Tổng số thuế TNCN đã khấu trừ</td>
							   <td class="align-c"><b>[32]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuCNhuongCKhoan/ct32)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>III</b></td>       <td colspan="3"><b>Thu nhập từ bản quyền, nhượng quyền thương mại</b></td>     </tr>
							  <tr>
							   <td class="align-c">1</td>
							   <td>Tổng thu nhập tính thuế</td>
							   <td class="align-c"><b>[33]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuBanQuyenTMai/ct33)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td>Tổng số thuế TNCN đã khấu trừ</td>
							   <td class="align-c"><b>[34]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuBanQuyenTMai/ct34)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>IV</b></td>       <td colspan="3"><b>Thu nhập từ trúng thưởng</b></td>     </tr>
							  <tr>
							   <td class="align-c">1</td>
							   <td>Tổng thu nhập tính thuế</td>
							   <td class="align-c"><b>[35]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuTrungThuong/ct35)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td>Tổng số thuế TNCN đã khấu trừ</td>
							   <td class="align-c"><b>[36]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuTrungThuong/ct36)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>V</b></td>       <td colspan="3"><b>Thu nhập từ kinh doanh của cá nhân không cư trú</b></td>     </tr>
							  <tr>
							   <td class="align-c">1</td>
							   <td>Tổng thu nhập chịu thuế trả cho cá nhân</td>
							   <td class="align-c"><b>[37]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuKDoanhCuaCNhanKhongCuTru/ct37)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td>Tổng số thuế đã khấu trừ</td>
							   <td class="align-c"><b>[38]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuKDoanhCuaCNhanKhongCuTru/ct38)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>VI</b></td>       <td colspan="3"><b>Thu nhập từ chuyển nhượng vốn của cá nhân không cư trú</b></td>     </tr>
							  <tr>
							   <td class="align-c">1</td>
							   <td>Tổng giá trị chuyển nhượng vốn</td>
							   <td class="align-c"><b>[39]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuCNhuongVonCuaCNhanKhongCTru/ct39)"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">2</td>
							   <td>Tổng số thuế đã khấu trừ</td>
							   <td class="align-c"><b>[40]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThuNhapTuCNhuongVonCuaCNhanKhongCTru/ct40)"/></td>
							 </tr>  
						   </table>
				</td>
			</tr>
						 
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
	</xsl:template>		
</xsl:stylesheet>