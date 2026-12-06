<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat"> 
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader">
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
                
            </table>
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
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[12] Tên đại lý thuế (nếu có): </b>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[13] Mã số thuế: </b>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[14]</b> Địa chỉ: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[15]</b> Quận/Huyện: 
                        </td>
                        <td colspan="2">
                            <b>[16] </b>Tỉnh/Thành phố: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[17]</b> Điện thoại: 
                        </td>
                        <td>
                            <b>[18]</b> Fax: 
                        </td>
                        <td>
                            <b>[19]</b> E-mail: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[20] </b> Hợp đồng đại lý thuế: Số  
                        </td>
                        <td colspan="2"> Ngày: 
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[12] Tên đại lý thuế (nếu có): </b>
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[13] Mã số thuế: </b>
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                        </td>
                        <td colspan="2">
                            <b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                        </td>
                        <td>
                            <b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                        </td>
                        <td>
                            <b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                        </td>
                        <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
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
		 <xsl:variable name="CNhanCTru" select="$tkchinh/CANHANCUTRUCOTHUNHAPTUTIENLUONGTIENCONG"/>
		  <xsl:variable name="CNhanKCTru" select="$tkchinh/CANHANKHONGCUTRUTHUNHAPTUTIENLUONGTIENCONG"/>
		 <xsl:call-template name="tkhaiHeader">
		<xsl:with-param name="mauTKhai" select="'07/KK-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Dành cho cá nhân cư trú và cá nhân không cư trú có thu nhập từ tiền lương, tiền công khai thuế trực tiếp với cơ quan thuế)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<div class="donvitien"><i>Đơn vị tiền:  Đồng Việt Nam</i></div><br/>
							<table class="tkhai_table">
							<tr class="tkhaiheader">
							<td>STT</td>
							<td colspan="3">Chỉ tiêu </td>
							<td> Số tiền</td>
							</tr>	
							<tr>
								<td class="tkhaiheader">I</td>
								<td colspan="4" class="b"> Cá nhân cư trú có thu nhập từ tiền lương, tiền công:</td>
							</tr>
							<tr>
								<td class="align-c">1</td>
								<td colspan="2">Cá nhân có thu nhập ổn định không phải nộp tờ khai các quý tiếp theo</td>
								<td class="align-c"> <b>[21]</b></td>
								<td class="align-c"> 	
				                        <xsl:if test="$CNhanCTru/ct21 = 'true' ">
			                        	[X]				</xsl:if>
			                        	<xsl:if test="$CNhanCTru/ct21 = 'false' ">
					                   [	]			</xsl:if>		
								</td>
							</tr>
							<tr>
								<td class="align-c">2</td>
								<td colspan="2">Tổng thu nhập chịu thuế phát sinh trong kỳ </td>
								<td class="tkhaiheader">[22]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct22)"/></td>
							</tr>
							<tr>
								<td class="align-c">3</td>
								<td colspan="2">Trong đó thu nhập chịu thuế được miễn giảm theo Hiệp định</td>
								<td class="align-c"><b>[23]</b></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct23)"/></td>
							</tr>
							<tr>
								<td rowspan="6" class="align-c">4</td>
								<td colspan="2">Tổng các khoản giảm trừ</td>
								<td class="tkhaiheader">[24]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct24)"/></td>
							</tr>
							<tr>
								<td class="align-c">a</td>
								<td>Cho bản thân</td>
								<td class="tkhaiheader">[25]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct25)"/></td>
							</tr>
							<tr>
								<td class="align-c">b</td>
								<td>Cho người phụ thuộc</td>
								<td class="tkhaiheader">[26]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct26)"/></td>
							</tr>
							<tr>
								<td class="align-c">c</td>
								<td>Cho từ thiện, nhân đạo, khuyến học</td>
								<td class="tkhaiheader">[27]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct27)"/></td>
							</tr>
							<tr>
								<td class="align-c">d</td>
								<td>Các khoản đóng bảo hiểm được trừ</td>
								<td class="tkhaiheader">[28]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct28)"/></td>
							</tr>
							<tr>
								<td class="align-c">e</td>
								<td>Khoản đóng quỹ hưu trí tự nguyện được trừ</td>
								<td class="tkhaiheader">[29]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct29)"/></td>
							</tr>
							<tr>
								<td class="align-c">5</td>
								<td colspan="2">Tổng thu nhập tính thuế</td>
								<td class="tkhaiheader"> [30]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct30)"/> </td>
							</tr>
							<tr>
								<td class="align-c">6</td>
								<td colspan="2">Tổng số thuế thu nhập cá nhân phát sinh trong kỳ</td>
								<td class="tkhaiheader"> [31]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct31)"/></td>
							</tr>
							<tr>
								<td class="align-c">7</td>
								<td colspan="2">Tổng thu nhập chịu thuế làm căn cứ tính giảm thuế</td>
								<td class="tkhaiheader">[32]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct32)"/></td>
							</tr>
							<tr>
								<td class="align-c">8</td>
								<td colspan="2">Tổng số thuế thu nhập cá nhân được giảm</td>
								<td class="tkhaiheader">[33]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct33)"/></td>
							</tr>
							<tr>
								<td class="align-c">9</td>
								<td colspan="2">Tổng số thuế thu nhập cá nhân phải nộp</td>
								<td class="tkhaiheader">[34]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanCTru/ct34)"/></td>
							</tr>
							<tr>
								<td class="tkhaiheader">II</td>
								<td colspan="4" class="b"> Cá nhân không cư trú có thu nhập từ tiền lương, tiền công:</td>
							</tr>
							<tr>
								<td class="align-c">1</td>
								<td colspan="2">Tổng thu nhập tính thuế</td>
								<td class="tkhaiheader">[35]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanKCTru/ct35)"/></td>
							</tr>
							<tr>
								<td class="align-c">2</td>
								<td colspan="2">Mức thuế suất</td>
								<td class="tkhaiheader">[36]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanKCTru/ct36)"/></td>
							</tr>
							<tr>
								<td class="align-c">3</td>
								<td colspan="2">Tổng số thuế thu nhập cá nhân phải nộp</td>
								<td class="tkhaiheader">[37]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($CNhanKCTru/ct37)"/></td>
							</tr>
						   </table>
		</div>
							 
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